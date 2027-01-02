// Reproduce a bounded sample from the same Hegel streams as the survey.
// The exported workers let CRuby collect call traces outside the comparison.
use super::{SUITES, selected_families};
use anyhow::{Result, ensure};
use std::{collections::HashSet, fs, path::Path};

pub fn export(args: &[String], seed: u64, cases: u64, exact_encoding: bool) -> Result<u8> {
    ensure!(
        args.len() >= 2,
        "Use --export EMPTY_DIR LIMIT [--all | FAMILY ...]"
    );
    let dest = Path::new(&args[0]);
    let limit = args[1].parse::<usize>()?;
    ensure!(limit > 0, "Expected a positive sample limit");
    let selected = selected_families(&args[2..])?;
    fs::create_dir_all(dest)?;
    ensure!(
        fs::read_dir(dest)?.next().is_none(),
        "Use an empty export directory"
    );
    let mut index = String::new();
    for (i, suite) in SUITES.iter().enumerate() {
        let effective = suite.effective_seed(seed, i);
        let mut written = false;
        for &family in suite.families {
            if !selected.contains(&family) {
                continue;
            }
            if !written {
                super::write_source(
                    &dest.join(format!("{}.rb", suite.name)),
                    suite,
                    exact_encoding,
                )?;
                written = true;
            }
            let requests = suite.requests(family, effective, cases);
            let mut seen = HashSet::new();
            let sample: Vec<_> = requests
                .iter()
                .map(String::as_str)
                .filter(|q| seen.insert(*q))
                .take(limit)
                .collect();
            ensure!(!sample.is_empty(), "Empty sample for {family}");
            fs::write(dest.join(format!("{family}.txt")), sample.join("\n") + "\n")?;
            index.push_str(&format!(
                "{}\t{family}\t{effective}\t{}\n",
                suite.name,
                sample.len()
            ));
        }
    }
    fs::write(dest.join("index.tsv"), index)?;
    Ok(0)
}
