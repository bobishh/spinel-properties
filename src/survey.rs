use super::worker::Workers;
use anyhow::{Result, ensure};
use serde::Serialize;
use std::collections::{HashMap, HashSet};

#[derive(Serialize, Debug)]
pub struct Difference {
    pub input: String,
    expected: String,
    actual: String,
}
#[derive(Serialize, Debug)]
pub struct WorkerError {
    input: String,
    message: String,
}
#[derive(Serialize, Debug)]
#[serde(rename_all = "camelCase")]
pub struct ResultRow {
    pub suite: &'static str,
    pub family: String,
    pub seed: u64,
    pub draws: usize,
    pub unique: usize,
    pub unique_replies: usize,
    pub mismatches: usize,
    pub unsupported: usize,
    pub examples: Vec<Difference>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub worker_error: Option<WorkerError>,
}
impl Difference {
    fn first_step(&self) -> &str {
        let index = self
            .expected
            .split('|')
            .zip(self.actual.split('|'))
            .position(|(a, b)| a != b)
            .unwrap();
        self.input
            .split(':')
            .nth(2)
            .unwrap()
            .split(',')
            .nth(index)
            .unwrap()
    }
    fn bucket(&self, suite: &str) -> String {
        let v = self.input.split(':').collect::<Vec<_>>();
        let (family, op) = (v[0], v[1]);
        match suite {
            "state" => return format!("{op}/{}", self.first_step()),
            "text" => return v.get(4).copied().unwrap_or(op).into(),
            _ => {}
        }
        match family {
            "slice_literal" => {
                let text = hex::decode(&v[2][1..]).unwrap();
                let key = hex::decode(&v[3][1..]).unwrap();
                let outcome = if key.is_empty() {
                    "empty"
                } else if text.windows(key.len()).any(|part| part == key) {
                    "hit"
                } else {
                    "miss"
                };
                format!("{op}/{}/{outcome}", &v[3][..1])
            }
            "sub_encoding" | "lazy_limit" => v[1..4].join("/"),
            "transform_arity" => format!("{op}/{}/{}", v[2], v[5]),
            "deferred_hash" | "boxed_walk" => format!("{op}/{}", v[3]),
            "yield_shape" => format!("{op}/{}", v[2]),
            "join_coercion" => format!("{op}/{}", v[4]),
            "format_encoding" => {
                let mut key = format!("{op}/{}/{}", v[2], v[4]);
                if v[2].ends_with('c') {
                    let n = v[3][1..].parse::<i64>().unwrap();
                    key += match n {
                        ..0 => "/negative",
                        0..128 => "/ascii",
                        128..256 => "/high-byte",
                        _ => "/wide",
                    };
                }
                key
            }
            "str_format" => format!("{op}/{}", v[2]),
            "num_ops" | "parse_ops" => {
                if let Some(s) = self.expected.strip_prefix("value:") {
                    let digits = s.strip_prefix('-').unwrap_or(s);
                    if !digits.is_empty()
                        && digits.bytes().all(|b| b.is_ascii_digit())
                        && s.parse::<i64>().is_err()
                    {
                        return format!("{op}/outside-int64");
                    }
                }
                op.into()
            }
            _ => op.into(),
        }
    }
}

fn reply(input: &str, state: bool, pair: Result<(String, String)>) -> Result<(String, String)> {
    let (expected, actual) = pair?;
    if state {
        let count = input.split(':').nth(2).unwrap().split(',').count();
        for line in [&expected, &actual] {
            ensure!(
                line.split('|').count() == count && !line.split('|').any(str::is_empty),
                "Incomplete trace"
            )
        }
    }
    Ok((expected, actual))
}

fn difference(input: &str, expected: &str, actual: String) -> Option<Difference> {
    (expected != actual).then(|| Difference {
        input: input.into(),
        expected: expected.into(),
        actual,
    })
}

fn reduce(
    diff: &mut Difference,
    mut attempt: impl FnMut(&str) -> Result<Option<Difference>>,
) -> Result<(), WorkerError> {
    let mut parts = diff.input.split(':');
    let prefix = format!("{}:{}", parts.next().unwrap(), parts.next().unwrap());
    let mut steps = parts
        .next()
        .unwrap()
        .split(',')
        .map(String::from)
        .collect::<Vec<_>>();
    let action = diff.first_step().to_owned();
    let mut i = 0;
    while i < steps.len() {
        let mut shorter = steps.clone();
        shorter.remove(i);
        if shorter.contains(&action) {
            let input = format!("{prefix}:{}", shorter.join(","));
            let result = attempt(&input).map_err(|e| WorkerError {
                input,
                message: format!("{e:#}"),
            })?;
            if let Some(next) = result.filter(|d| d.first_step() == action) {
                *diff = next;
                steps = shorter;
                i = 0;
                continue;
            }
        }
        i += 1;
    }
    Ok(())
}

pub fn survey(
    suite: &'static str,
    family: &str,
    seed: u64,
    inputs: &[String],
    mut workers: Workers,
) -> ResultRow {
    let state = suite == "state";
    let mut row = ResultRow {
        suite,
        family: family.into(),
        seed,
        draws: 0,
        unique: 0,
        unique_replies: 0,
        mismatches: 0,
        unsupported: 0,
        examples: vec![],
        worker_error: None,
    };
    let mut seen = HashSet::new();
    let mut replies = HashSet::new();
    let mut groups = HashMap::<String, usize>::new();
    // Keep the pipe bounded even when a worker is stalled. Consume every
    // reply in order before running any additional minimization requests.
    'batches: while row.draws < inputs.len() {
        let remaining = &inputs[row.draws..];
        let mut n = 1;
        let mut bytes = remaining[0].len() + 1;
        while n < remaining.len().min(64) && bytes + remaining[n].len() < 4096 {
            bytes += remaining[n].len() + 1;
            n += 1;
        }
        let batch = &remaining[..n];
        if let Err(e) = workers.send(batch) {
            row.worker_error = Some(WorkerError {
                input: batch[0].clone(),
                message: format!("{e:#}"),
            });
            break;
        }
        for input in batch {
            let (expected, actual) = match reply(input, state, workers.read()) {
                Ok(result) => result,
                Err(e) => {
                    row.worker_error = Some(WorkerError {
                        input: input.clone(),
                        message: format!("{e:#}"),
                    });
                    break 'batches;
                }
            };
            row.draws += 1;
            if actual == "error:NotImplementedError" && actual != expected {
                row.unsupported += 1;
            }
            seen.insert(input);
            let result = difference(input, &expected, actual);
            replies.insert(expected);
            let Some(diff) = result else { continue };
            row.mismatches += 1;
            let key = diff.bucket(suite);
            if let Some(&index) = groups.get(&key) {
                if input.len() < row.examples[index].input.len() {
                    row.examples[index] = diff
                }
            } else if suite != "text" || groups.len() < 16 {
                groups.insert(key, row.examples.len());
                row.examples.push(diff)
            }
        }
    }
    row.unique = seen.len();
    row.unique_replies = replies.len();
    if state && row.worker_error.is_none() {
        for diff in &mut row.examples {
            if let Err(error) = reduce(diff, |input| {
                workers.send(&[input.into()])?;
                let (expected, actual) = reply(input, true, workers.read())?;
                Ok(difference(input, &expected, actual))
            }) {
                row.worker_error = Some(error);
                break;
            }
        }
    }
    if row.worker_error.is_none()
        && let Err(e) = workers.finish()
    {
        row.worker_error = Some(WorkerError {
            input: String::new(),
            message: format!("{e:#}"),
        });
    }
    row
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Report, suites::SUITES};
    use std::fs;

    fn run(suite: &'static str, name: &str, requests: Vec<String>, script: &str) -> ResultRow {
        let dir = tempfile::tempdir().unwrap();
        let reference = dir.path().join("oracle.rb");
        let candidate = dir.path().join("candidate.rb");
        fs::write(&reference,"STDOUT.sync=true; STDIN.each_line { |s| puts s.chomp.split(':').last.split(',').map { 'ok' }.join('|') }").unwrap();
        fs::write(&candidate, script).unwrap();
        let peers = Workers::scripts(&reference, &candidate);
        survey(suite, name, 2, &requests, peers)
    }
    #[test]
    fn unsupported_requests_are_differences_and_the_worker_continues() {
        let row = run(
            "probe",
            "sample",
            vec!["sample:a".into(), "sample:b".into()],
            "STDOUT.sync=true; STDIN.gets; puts 'error:NotImplementedError'; STDIN.gets; puts 'ok'",
        );
        assert_eq!((row.draws, row.mismatches, row.unsupported), (2, 1, 1));
        assert!(row.worker_error.is_none());
    }
    #[test]
    fn a_matching_last_reply_does_not_hide_worker_failure() {
        for (script, reason) in [
            ("STDIN.gets; puts 'ok'; puts 'extra'; exit 1", "extra reply"),
            (
                "STDOUT.sync=true; STDIN.each_line { puts 'ok' }; print 'tail'",
                "unterminated worker reply",
            ),
            (
                "STDOUT.sync=true; STDIN.each_line { puts 'ok' }; exit 7",
                "7",
            ),
        ] {
            let row = run("text", "captures", vec!["captures:61:62".into()], script);
            assert_eq!((row.draws, row.mismatches), (1, 0));
            let report = Report {
                build_errors: vec![],
                ruby: "ruby".into(),
                spinel: "spinel".into(),
                exact_encoding: false,
                cases: 1,
                seed: 2,
                results: vec![row],
            };
            assert_eq!(report.status(false), 2, "{script}");
            assert_eq!(report.status(true), 2, "{script}");
            let json = serde_json::to_value(&report).unwrap();
            let message = json["results"][0]["workerError"]["message"]
                .as_str()
                .unwrap();
            assert!(
                message.contains("Spinel") && message.contains(reason),
                "{message}"
            );
        }
    }
    #[test]
    fn shutdown_preserves_reduced_examples() {
        let row = run(
            "state",
            "array_state",
            vec!["array_state:pair:shift,push".into()],
            "STDOUT.sync=true; STDIN.each_line { |s| puts s.include?('shift') ? 'ok|bad' : 'bad' }; exit 7",
        );
        assert_eq!(row.unique_replies, 1);
        assert_eq!(row.examples[0].input, "array_state:pair:push");
        assert_eq!(row.mismatches, 1);
        assert!(row.worker_error.unwrap().message.contains("7"));
    }
    #[test]
    fn survey_preserves_failures_and_reduces_state() {
        let requests =
            SUITES
                .iter()
                .find(|s| s.name == "state")
                .unwrap()
                .requests("array_state", 13, 200);
        let r = run(
            "state",
            "array_state",
            requests,
            "STDOUT.sync=true; STDIN.each_line { |s| puts s.chomp.split(':').last.split(',').map { |x| x=='push' ? 'bad' : 'ok' }.join('|') }",
        );
        assert_eq!(r.draws, 200);
        assert!(r.mismatches > 0 && r.mismatches < 200);
        assert!(r.examples.iter().all(|d| d.input.ends_with(":push")));
        let mut report = Report {
            build_errors: vec![],
            ruby: "ruby".into(),
            spinel: "spinel".into(),
            exact_encoding: false,
            cases: 200,
            seed: 2,
            results: vec![r],
        };
        assert!(report.summary().contains("| array_state | 2 | 200 |"));
        assert_eq!(report.status(false), 0);
        assert_eq!(report.status(true), 1);
        let failed = run("text", "captures", vec!["captures:61:62".into()], "exit 1");
        assert!(failed.worker_error.is_some());
        assert_eq!((failed.draws, failed.mismatches), (0, 0));
        report.results.push(failed);
        assert_eq!(report.status(false), 2);
    }
    #[test]
    fn errors_during_reduction_keep_the_original_evidence() {
        let input = "array_state:pair:shift,push";
        let r = run(
            "state",
            "array_state",
            vec![input.into()],
            "STDOUT.sync=true; STDIN.each_line { |s| exit 1 unless s.include?('shift'); puts 'ok|bad' }",
        );
        assert_eq!(r.worker_error.unwrap().input, "array_state:pair:push");
        assert_eq!(r.examples[0].input, input);
        assert_eq!(r.mismatches, 1);
        assert!(reply(input, true, Ok(("ok".into(), "ok".into()))).is_err());
    }
    #[test]
    fn trace_requires_both_operations() {
        let mut diff = Difference {
            input: "array_state:pair:dup,alias,freeze,push,shift".into(),
            expected: "a|a|a|a|a".into(),
            actual: "a|a|a|b|a".into(),
        };
        reduce(&mut diff, |s| {
            if !s.contains("freeze") {
                return Ok(None);
            }
            let steps = s.split(':').nth(2).unwrap().split(',').collect::<Vec<_>>();
            let actual = steps
                .iter()
                .map(|&x| if x == "push" { "b" } else { "a" })
                .collect::<Vec<_>>()
                .join("|");
            Ok(difference(s, &vec!["a"; steps.len()].join("|"), actual))
        })
        .unwrap();
        assert_eq!(diff.input, "array_state:pair:freeze,push");
    }
    #[test]
    fn patterns_are_bounded_in_discovery_order() {
        let r = run(
            "text",
            "generated",
            (0..100).map(|i| format!("generated:{i:02}:61")).collect(),
            "STDOUT.sync=true; STDIN.each_line { puts 'bad' }",
        );
        assert_eq!((r.examples.len(), r.mismatches), (16, 100));
        assert_eq!(r.examples[15].input, "generated:15:61");
    }
    #[test]
    fn independent_observations_get_independent_examples() {
        let key = |s: &str, t: &str| {
            Difference {
                input: s.into(),
                expected: format!("value:{t}"),
                actual: "".into(),
            }
            .bucket("collections")
        };
        for (a, b) in [
            (
                "lazy_limit:upto:complex:next:1:2:0",
                "lazy_limit:upto:complex:size:1:2:0",
            ),
            ("yield_shape:map:array:1:2", "yield_shape:map:many:1:2"),
            (
                "transform_arity:values:nil:1:2:1",
                "transform_arity:values:nil:1:2:2",
            ),
            (
                "boxed_walk:each:1,2:write:7",
                "boxed_walk:each:1,2:delete:0",
            ),
            (
                "slice_literal:utf8:uc3a9:ba9",
                "slice_literal:utf8:uc3a9:bff",
            ),
            ("slice_literal:utf8:uc3a9:ba9", "slice_literal:utf8:uc3a9:b"),
            ("str_format:%:%c:a1,u61", "str_format:%:%.0s:a1,u61"),
            (
                "format_encoding:sprintf:%c:i128:ascii",
                "format_encoding:sprintf:%c:i128:bin",
            ),
            (
                "format_encoding:%:%c:i0:ascii",
                "format_encoding:%:%c:i128:ascii",
            ),
            (
                "format_encoding:%:%c:i128:ascii",
                "format_encoding:%:%c:i256:ascii",
            ),
        ] {
            assert_ne!(key(a, "1"), key(b, "1"))
        }
        assert_ne!(
            key("num_ops:<<:1:63", "9223372036854775808"),
            key("num_ops:<<:100:0", "100")
        );
    }
}
