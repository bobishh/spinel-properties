#![cfg(unix)]
use std::{fs, os::unix::fs::PermissionsExt, process::Command};

fn report(root: &std::path::Path) -> (std::path::PathBuf, serde_json::Value) {
    let dir = fs::read_dir(root)
        .unwrap()
        .filter_map(Result::ok)
        .map(|e| e.path())
        .find(|p| p.is_dir())
        .unwrap();

    let data = serde_json::from_slice(&fs::read(dir.join("report.json")).unwrap()).unwrap();
    (dir, data)
}

#[test]
fn mismatched_flux_target_stops_before_creating_reports() {
    let temp = tempfile::tempdir().unwrap();
    let interpreter = temp.path().join("fluxpinel");
    fs::write(
        &interpreter,
        r#"#!/bin/sh
test "$1" = --version || exit 7
echo 'fluxpinel 1 (spinel abcdef, ruby 4.0.99) [test]'
"#,
    )
    .unwrap();
    fs::set_permissions(&interpreter, fs::Permissions::from_mode(0o755)).unwrap();
    let reports = temp.path().join("reports");
    let output = Command::new(env!("CARGO_BIN_EXE_spinel-properties"))
        .env_remove("GITHUB_STEP_SUMMARY")
        .env("FLUXPINEL", interpreter)
        .env("REPORTS", &reports)
        .env("CASES", "1")
        .arg("boolean_order")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2));
    let error = String::from_utf8_lossy(&output.stderr);
    assert!(error.contains("requires CRuby 4.0.99"), "{error}");
    assert!(!reports.exists());
}

#[test]
fn compiler_failure_keeps_other_suites_and_exits_two() {
    let temp = tempfile::tempdir().unwrap();
    let compiler = temp.path().join("compiler");
    fs::write(
        &compiler,
        r#"#!/bin/sh
case "$1" in
  --version) echo test-compiler ;;
  */boundaries.rb) exit 7 ;;
  *) printf '#!/usr/bin/env ruby\n' > "$3"; cat "$1" >> "$3"; chmod +x "$3" ;;
esac
"#,
    )
    .unwrap();
    fs::set_permissions(&compiler, fs::Permissions::from_mode(0o755)).unwrap();
    let output = Command::new(env!("CARGO_BIN_EXE_spinel-properties"))
        .env_remove("FLUXPINEL")
        .env_remove("GITHUB_STEP_SUMMARY")
        .env("SPINEL", compiler)
        .env("REPORTS", temp.path())
        .env("CASES", "4")
        .env("SEED", "50")
        .args(["radix", "hex_float", "ensure_flow"])
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2));
    let (dir, report) = report(temp.path());
    assert_eq!(report["buildErrors"][0]["suite"], "boundaries");
    assert_eq!(
        report["buildErrors"][0]["families"],
        serde_json::json!(["radix", "hex_float"])
    );
    assert_eq!(report["results"][0]["family"], "ensure_flow");
    assert_eq!(report["results"][0]["draws"], 4);
    let summary = fs::read_to_string(dir.join("summary.md")).unwrap();
    assert!(summary.contains("radix") && summary.contains("ensure_flow"));
}

#[test]
fn unterminated_reply_is_a_worker_error_even_when_the_value_matches() {
    let temp = tempfile::tempdir().unwrap();
    let interpreter = temp.path().join("interpreter");
    fs::write(
        &interpreter,
        r#"#!/usr/bin/env ruby
if ARGV.first == "--version"
  puts "fluxpinel 1 (spinel test, ruby #{RUBY_VERSION}) [test]"
  exit
end
require "open3"
answer, status = Open3.capture2(RbConfig.ruby, "--enable-frozen-string-literal", ARGV.first, stdin_data: STDIN.gets)
abort unless status.success?
print answer.chomp
"#,
    )
    .unwrap();
    fs::set_permissions(&interpreter, fs::Permissions::from_mode(0o755)).unwrap();
    let output = Command::new(env!("CARGO_BIN_EXE_spinel-properties"))
        .env_remove("GITHUB_STEP_SUMMARY")
        .env("FLUXPINEL", interpreter)
        .env("REPORTS", temp.path())
        .env("CASES", "1")
        .env("SEED", "1270309")
        .arg("boolean_order")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2));
    let row = &report(temp.path()).1["results"][0];
    assert_eq!(row["draws"], 0);
    assert_eq!(row["uniqueReplies"], 0);
    assert_eq!(row["mismatches"], 0);
    assert!(
        row["workerError"]["input"]
            .as_str()
            .unwrap()
            .starts_with("boolean_order:")
    );
    assert!(
        row["workerError"]["message"]
            .as_str()
            .unwrap()
            .contains("unterminated")
    );
}

#[test]
fn export_preserves_survey_seeds_and_limits_unique_samples() {
    let dir = tempfile::tempdir().unwrap();
    let result = Command::new(env!("CARGO_BIN_EXE_spinel-properties"))
        .env("CASES", "32")
        .env("SEED", "80")
        .args([
            "--export",
            dir.path().to_str().unwrap(),
            "4",
            "hash_count_item",
            "str_format",
        ])
        .output()
        .unwrap();
    assert!(
        result.status.success(),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
    for (suite, family) in [
        ("collections", "str_format"),
        ("flow_more", "hash_count_item"),
    ] {
        let data = fs::read_to_string(dir.path().join(format!("{family}.txt"))).unwrap();
        assert_eq!(data.lines().count(), 4);
        assert_eq!(
            data.lines().collect::<std::collections::HashSet<_>>().len(),
            4
        );
        assert!(
            data.lines()
                .all(|line| line.starts_with(&format!("{family}:")))
        );
        assert!(dir.path().join(format!("{suite}.rb")).is_file());
    }
    let inventory = fs::read_to_string(dir.path().join("index.tsv")).unwrap();
    assert!(inventory.contains("collections\tstr_format\t81\t4"));
    assert_eq!(inventory.lines().count(), 2);
}

#[test]
fn exact_encoding_preserves_ascii_labels_in_survey_and_export() {
    let mut legacy_inputs = None;
    for exact in [false, true] {
        let temp = tempfile::tempdir().unwrap();
        let interpreter = temp.path().join("interpreter");
        fs::write(
            &interpreter,
            r#"#!/usr/bin/env ruby
if ARGV.first == "--version"
  puts "fluxpinel 1 (spinel test, ruby #{RUBY_VERSION}) [test]"
else
  exec RbConfig.ruby, *ARGV
end
"#,
        )
        .unwrap();
        fs::set_permissions(&interpreter, fs::Permissions::from_mode(0o755)).unwrap();
        let runner = || {
            let mut cmd = Command::new(env!("CARGO_BIN_EXE_spinel-properties"));
            cmd.env_remove("GITHUB_STEP_SUMMARY")
                .env_remove("EXACT_ENCODING")
                .env("FLUXPINEL", &interpreter)
                .env("REPORTS", temp.path())
                .env("CASES", "128")
                .env("SEED", "20270102");
            if exact {
                cmd.env("EXACT_ENCODING", "1");
            }
            cmd
        };
        let families = ["float_format", "float_divmod"];
        let result = runner().args(families).output().unwrap();
        assert!(result.status.success(), "{:?}", result);
        let (dir, data) = report(temp.path());
        let export = temp.path().join("export");
        assert!(
            runner()
                .arg("--export")
                .arg(&export)
                .arg("128")
                .args(families)
                .status()
                .unwrap()
                .success()
        );
        let program = dir.join("floating.rb");
        assert_eq!(
            fs::read(&program).unwrap(),
            fs::read(export.join("floating.rb")).unwrap()
        );
        for (index, family) in families.iter().enumerate() {
            let inputs = export.join(format!("{family}.txt"));
            let replay = Command::new("ruby")
                .env_remove("EXACT_ENCODING")
                .arg(&program)
                .stdin(fs::File::open(&inputs).unwrap())
                .output()
                .unwrap();
            assert!(replay.status.success());
            let stdout = String::from_utf8(replay.stdout).unwrap();
            if *family == "float_format" {
                assert_eq!(stdout.contains("US-ASCII"), exact);
                assert_eq!(stdout.contains("UTF-8"), !exact);
                let bytes = fs::read(inputs).unwrap();
                assert_eq!(legacy_inputs.get_or_insert(bytes.clone()), &bytes);
            } else {
                assert!(stdout.contains("error:ZeroDivisionError"));
            }
            let replies = stdout.lines().collect::<std::collections::HashSet<_>>();
            let row = &data["results"][index];
            assert_eq!(row["family"], *family);
            assert_eq!(row["unique"], stdout.lines().count());
            assert!(replies.len() < stdout.lines().count());
            assert_eq!(row["uniqueReplies"], replies.len());
        }
        assert_eq!(data["exactEncoding"], exact);
    }
}

#[test]
fn missing_flux_target_is_rejected_before_starting_the_survey() {
    let temp = tempfile::tempdir().unwrap();
    let reports = temp.path().join("reports");
    let output = Command::new(env!("CARGO_BIN_EXE_spinel-properties"))
        .env_remove("GITHUB_STEP_SUMMARY")
        .env("FLUXPINEL", "ruby")
        .env("REPORTS", &reports)
        .env("CASES", "1")
        .arg("boolean_order")
        .output()
        .unwrap();
    assert_eq!(output.status.code(), Some(2));
    let error = String::from_utf8_lossy(&output.stderr);
    assert!(error.contains("Missing Ruby target"), "{error}");
    assert!(!reports.exists());
}
