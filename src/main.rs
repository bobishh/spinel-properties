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
fn version(cmd: &str) -> Result<String> {
    let out = Command::new(cmd)
        .arg("--version")
        .output()
        .with_context(|| format!("Running {cmd}"))?;
    ensure!(out.status.success(), "{cmd} --version failed");
    Ok(String::from_utf8(out.stdout)?.trim().to_owned())
}

#[derive(Serialize)]
struct Report {
    ruby: String,
    spinel: String,
    cases: u64,
    seed: u64,
    results: Vec<ResultRow>,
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
        let mut table = String::from(
            "## CRuby comparison\n\n| Family | Seed | Draws | Unique inputs | Different replies | Worker errors |\n|---|---:|---:|---:|---:|---:|\n",
        );
        for row in &self.results {
            table += &format!(
                "| {} | {} | {} | {} | {} | {} |\n",
                row.family,
                row.seed,
                row.draws,
                row.unique,
                row.mismatches,
                u8::from(row.worker_error.is_some())
            );
        }
        table
    }
    fn status(&self, strict: bool) -> u8 {
        if self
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
fn run() -> Result<u8> {
    let selected: Vec<_> = env::args().skip(1).collect();
    let all = SUITES
        .iter()
        .flat_map(|s| s.families.iter().copied())
        .collect::<Vec<_>>();
    if selected == ["--list"] {
        println!("{}", all.join("\n"));
        return Ok(0);
    }
    for name in &selected {
        ensure!(
            all.contains(&name.as_str()),
            "Unknown family {name}. See --list."
        )
    }
    let cases = setting("CASES", "1000").parse::<u64>()?;
    let seed = setting("SEED", "20608").parse::<u64>()?;
    ensure!(
        cases > 0 && seed <= u64::MAX - SUITES.len() as u64,
        "Invalid case count or seed"
    );
    let ruby = setting("RUBY", "ruby");
    let spinel = setting("SPINEL", "spinel");
    let mut report = Report {
        ruby: version(&ruby)?,
        spinel: version(&spinel)?,
        cases,
        seed,
        results: vec![],
    };
    ensure!(report.ruby.starts_with("ruby 4.0."), "Expected CRuby 4.0.x");
    let root = env::current_dir()?.join(setting("REPORTS", "reports"));
    fs::create_dir_all(&root)?;
    let dir = tempfile::Builder::new()
        .prefix("run-")
        .tempdir_in(root)?
        .keep();
    println!("{} {} {}", dir.display(), report.ruby, report.spinel);
    for (index, suite) in SUITES.iter().enumerate() {
        let families: Vec<_> = if selected.is_empty() {
            suite.families.to_vec()
        } else {
            selected
                .iter()
                .map(String::as_str)
                .filter(|n| suite.families.contains(n))
                .collect()
        };
        if families.is_empty() {
            continue;
        }
        let binary = dir.join(suite.name);
        let source = binary.with_extension("rb");
        fs::write(&source, suite.source())?;
        worker::compile(&spinel, &source, &binary)?;
        let effective = seed + index as u64;
        for name in families {
            let mut workers = worker::Workers::start(&ruby, &source, &binary)?;
            let inputs = suite.requests(name, effective, cases);
            let result = survey::survey(suite.name, name, effective, &inputs, &mut workers);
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
