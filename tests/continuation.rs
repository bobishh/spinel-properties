#![cfg(unix)]
use std::{fs, os::unix::fs::PermissionsExt, process::Command};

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
    let dir = fs::read_dir(temp.path())
        .unwrap()
        .filter_map(Result::ok)
        .map(|e| e.path())
        .find(|p| p.is_dir())
        .unwrap();
    let report: serde_json::Value =
        serde_json::from_slice(&fs::read(dir.join("report.json")).unwrap()).unwrap();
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
