mod export;
mod suites;
mod survey;
mod worker;
use anyhow::{Context, Result, ensure};
use serde::Serialize;
use std::{env, fs, io::Write, path::Path, process::Command};
use suites::SUITES;
use survey::ResultRow;

fn setting(key: &str, default: &str) -> String {
    env::var(key).unwrap_or_else(|_| default.into())
}
fn write_source(path: &Path, suite: &suites::Suite, exact_encoding: bool) -> Result<()> {
    // Keep the original worker byte-for-byte in the default mode.
    const FOLD: &str = "  # legacy encoding fold";
    let source = suite.source();
    let program = if exact_encoding {
        source
            .split_inclusive('\n')
            .filter(|line| !line.contains(FOLD))
            .collect::<String>()
    } else {
        source.replace(FOLD, "")
    };
    fs::write(path, program)?;
    Ok(())
}

fn version(cmd: &str) -> Result<String> {
    let out = Command::new(cmd)
        .arg("--version")
        .output()
        .with_context(|| format!("Running {cmd}"))?;
    ensure!(out.status.success(), "{cmd} --version failed");
    Ok(String::from_utf8(out.stdout)?.trim().to_owned())
}

#[derive(Serialize)]
struct BuildError {
    suite: &'static str,
    families: Vec<&'static str>,
    message: String,
}

#[derive(Serialize)]
struct Report {
    ruby: String,
    spinel: String,
    cases: u64,
    seed: u64,
    #[serde(rename = "exactEncoding")]
    exact_encoding: bool,
    results: Vec<ResultRow>,
    #[serde(rename = "buildErrors", skip_serializing_if = "Vec::is_empty")]
    build_errors: Vec<BuildError>,
}
impl Report {
    fn save(&self, dir: &Path) -> Result<()> {
        fs::write(
            dir.join("report.json"),
            serde_json::to_string_pretty(self)? + "\n",
        )?;
        Ok(())
    }
    fn summary(&self) -> String {
        let mut table = format!(
            "## CRuby comparison\n\nEXACT_ENCODING={}\n\n| Family | Seed | Draws | Unique inputs | Unique CRuby replies | Different replies | Of which unsupported | Worker errors |\n|---|---:|---:|---:|---:|---:|---:|---:|\n",
            u8::from(self.exact_encoding),
        );
        for row in &self.results {
            table += &format!(
                "| {} | {} | {} | {} | {} | {} | {} | {} |\n",
                row.family,
                row.seed,
                row.draws,
                row.unique,
                row.unique_replies,
                row.mismatches,
                row.unsupported,
                u8::from(row.worker_error.is_some())
            );
        }
        if !self.build_errors.is_empty() {
            table += "\n### Could not compile (no draws)\n\n";
            for error in &self.build_errors {
                table += &format!(
                    "- `{}` — {} ({})\n",
                    error.suite,
                    error.families.join(", "),
                    error.message
                );
            }
        }
        table
    }
    fn status(&self, strict: bool) -> u8 {
        if !self.build_errors.is_empty()
            || self
                .results
                .iter()
                .any(|r| r.worker_error.is_some() || r.draws == 0)
        {
            2
        } else if strict && self.results.iter().any(|r| r.mismatches > 0) {
            1
        } else {
            0
        }
    }
}
fn selected_families(args: &[String]) -> Result<Vec<&'static str>> {
    if args == ["--review"] {
        return Ok(SUITES
            .iter()
            .filter(|s| s.is_review())
            .flat_map(|s| s.families.iter().copied())
            .collect());
    }
    // These programs exercise calls that older compilers cannot lower to C.
    let available = SUITES
        .iter()
        .filter(|s| !args.is_empty() || !matches!(s.name, "complex_limit" | "comparison_details"))
        .flat_map(|s| s.families.iter().copied())
        .collect::<Vec<_>>();
    if args.is_empty() || args == ["--all"] || args == ["--list"] {
        return Ok(available);
    }
    args.iter()
        .map(|name| {
            available
                .iter()
                .copied()
                .find(|&f| f == name)
                .with_context(|| format!("Unknown family {name}. See --list."))
        })
        .collect()
}

fn run() -> Result<u8> {
    let args: Vec<_> = env::args().skip(1).collect();
    if args == ["--list"] {
        println!("{}", selected_families(&args)?.join("\n"));
        return Ok(0);
    }
    let cases = setting("CASES", "1000").parse::<u64>()?;
    let seed = setting("SEED", "20608").parse::<u64>()?;
    ensure!(
        cases > 0 && seed <= u64::MAX - SUITES.len() as u64,
        "Invalid case count or seed"
    );
    let exact_encoding = match setting("EXACT_ENCODING", "0").as_str() {
        "0" => false,
        "1" => true,
        _ => anyhow::bail!("EXACT_ENCODING must be 0 or 1"),
    };
    if args.first().map(String::as_str) == Some("--export") {
        return export::export(&args[1..], seed, cases, exact_encoding);
    }

    let ruby = setting("RUBY", "ruby");
    let (spinel, interpreted) = match env::var("FLUXPINEL") {
        Ok(path) => (path, true),
        Err(_) => (setting("SPINEL", "spinel"), false),
    };
    let mut report = Report {
        ruby: version(&ruby)?,
        spinel: version(&spinel)?,
        cases,
        seed,
        exact_encoding,
        results: vec![],
        build_errors: vec![],
    };
    ensure!(report.ruby.starts_with("ruby 4.0."), "Expected CRuby 4.0.x");
    if interpreted {
        let (_, suffix) = report
            .spinel
            .split_once(", ruby ")
            .context("Missing Ruby target in Fluxpinel version")?;
        let (target, _) = suffix
            .split_once(')')
            .context("Invalid Fluxpinel version")?;
        ensure!(
            report.ruby.split_whitespace().nth(1) == Some(target),
            "Fluxpinel requires CRuby {target}, got {}",
            report.ruby
        );
    }
    if args == ["--check-versions"] {
        ensure!(
            interpreted,
            "Set FLUXPINEL to check the target Ruby version"
        );
        println!("{}\n{}", report.ruby, report.spinel);
        return Ok(0);
    }
    let selected = selected_families(&args)?;
    let root = env::current_dir()?.join(setting("REPORTS", "reports"));
    fs::create_dir_all(&root)?;
    let dir = tempfile::Builder::new()
        .prefix("run-")
        .tempdir_in(root)?
        .keep();
    println!("{} {} {}", dir.display(), report.ruby, report.spinel);
    for (index, suite) in SUITES.iter().enumerate() {
        let families: Vec<_> = selected
            .iter()
            .copied()
            .filter(|n| suite.families.contains(n))
            .collect();
        if families.is_empty() {
            continue;
        }
        let binary = dir.join(suite.name);
        let source = binary.with_extension("rb");
        write_source(&source, suite, exact_encoding)?;
        let mut candidate = match worker::prepare(&spinel, &source, &binary, interpreted) {
            Ok(command) => command,
            Err(error) => {
                eprintln!("{}: {error:#}", suite.name);
                report.build_errors.push(BuildError {
                    suite: suite.name,
                    families,
                    message: format!("{error:#}"),
                });
                report.save(&dir)?;
                continue;
            }
        };
        let effective = suite.effective_seed(seed, index);
        for name in families {
            let workers = worker::Workers::start(&ruby, &source, &mut candidate)?;
            let inputs = suite.requests(name, effective, cases);
            let result = survey::survey(suite.name, name, effective, &inputs, workers);
            for (i, diff) in result.examples.iter().enumerate() {
                let stem = dir.join(format!("{name}-{}", i + 1));
                fs::write(stem.with_extension("txt"), format!("{}\n", diff.input))?;
                if suite.name == "state" {
                    fs::write(stem.with_extension("rb"), suites::standalone(&diff.input)?)?
                }
            }
            println!(
                "{name} {} draws, {} unique, {} differences",
                result.draws, result.unique, result.mismatches
            );
            if let Some(err) = &result.worker_error {
                eprintln!("{name} {err:?}")
            }
            report.results.push(result);
            report.save(&dir)?;
        }
    }
    let summary = report.summary();
    fs::write(dir.join("summary.md"), &summary)?;
    if let Some(path) = env::var_os("GITHUB_STEP_SUMMARY") {
        fs::OpenOptions::new()
            .create(true)
            .append(true)
            .open(path)?
            .write_all(summary.as_bytes())?
    }
    Ok(report.status(setting("STRICT", "0") == "1"))
}
fn main() -> std::process::ExitCode {
    match run() {
        Ok(code) => code.into(),
        Err(e) => {
            eprintln!("{e:#}");
            2.into()
        }
    }
}

#[cfg(test)]
mod tests;
