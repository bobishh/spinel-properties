use super::*;
use std::collections::HashSet;
use std::process::Stdio;

fn ruby(source: &str, inputs: &[String]) -> Vec<String> {
    let file = tempfile::NamedTempFile::new().unwrap();
    fs::write(file.path(), source).unwrap();
    let mut child = Command::new("ruby")
        .arg("--enable-frozen-string-literal")
        .arg(file.path())
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .spawn()
        .unwrap();
    let mut stdin = child.stdin.take().unwrap();
    let data = inputs.join("\n") + "\n";
    let writer = std::thread::spawn(move || stdin.write_all(data.as_bytes()).unwrap());
    let out = child.wait_with_output().unwrap();
    writer.join().unwrap();
    assert!(out.status.success());
    String::from_utf8(out.stdout)
        .unwrap()
        .lines()
        .map(String::from)
        .collect()
}
fn replies(suite: &str, inputs: &[&str]) -> Vec<String> {
    let s = SUITES.iter().find(|s| s.name == suite).unwrap();
    ruby(
        &s.source(),
        &inputs.iter().map(|s| s.to_string()).collect::<Vec<_>>(),
    )
}
fn draw(name: &str, count: u64, seed: u64) -> Vec<String> {
    SUITES
        .iter()
        .find(|s| s.families.contains(&name))
        .unwrap()
        .requests(name, seed, count)
}
#[test]
fn families_are_unique_and_repeatable() {
    let mut names = HashSet::new();
    for s in SUITES {
        assert!(s.source().starts_with("# frozen_string_literal: true\n"));
        let mut inputs = vec![];
        for &name in s.families {
            assert!(names.insert(name));
            let rows = draw(name, 8, 17);
            assert_eq!(rows, draw(name, 8, 17));
            assert_eq!(rows.len(), 8);
            for r in rows {
                assert_eq!(r.split(':').next(), Some(name));
                assert!(!r.contains(['\n', '\r']));
                inputs.push(r)
            }
        }
        assert_eq!(ruby(&s.source(), &inputs).len(), inputs.len());
    }
    assert_eq!(names.len(), 582);
}
#[test]
fn generative_coverage() {
    let formats = draw("str_format", 1200, 21193).join("\n");
    for spec in [":%c:a1,i", ":%.0s:", ":%.0s%s:", "b61ff", ":bin"] {
        assert!(formats.contains(spec), "{spec}")
    }
    assert!(draw("clusters", 300, 21193).iter().any(|s| {
        hex::decode(s.split(':').nth(2).unwrap())
            .unwrap()
            .contains(&9)
    }));
    let indexed = draw("hash_indexed", 500, 21428);
    for op in ["inline", "stored", "delete", "insert", "next_values"] {
        assert!(
            indexed.iter().any(|s| s.contains(":pair:")
                && s.split(':').nth(2).unwrap().split(',').any(|v| v == op)),
            "{op}"
        );
    }
    let format = draw("format_encoding", 2000, 21428).join("\n");
    for pattern in [":sprintf:", ":%:", ":%c:i128:ascii"] {
        assert!(format.contains(pattern), "{pattern}")
    }
    let sub = draw("sub_encoding", 500, 21187).join("\n");
    for mode in ["bin", "utf8", "ascii"] {
        assert!(sub.contains(&format!(":indexed:empty:{mode}:")))
    }
    let numeric = draw("join_numeric", 300, 21187).join("\n");
    for op in ["int", "float", "boxed_int", "boxed_float"] {
        assert!(numeric.contains(&format!(":{op}:")))
    }
    let joins = draw("join_coercion", 300, 21187).join("\n");
    for op in ["str", "ary", "fallback", "bad_str", "bad_ary", "second"] {
        assert!(joins.contains(&format!(":{op}:")))
    }
    assert!(draw("slice_literal", 300, 21187).iter().any(|s| {
        hex::decode(&s.rsplit(':').next().unwrap()[1..])
            .unwrap()
            .contains(&0)
    }));
}
#[test]
fn incompatible_scan_does_not_stop_the_worker() {
    let r = replies("text", &["binary:c3a9:ff", "binary:61:61"]);
    assert_eq!(r[0], "incompatible encoding");
    assert!(r[1].starts_with('['));
}
#[test]
fn exact_join_and_format_encodings() {
    let r = replies(
        "collections",
        &[
            "join_encoding:0:12",
            "join_encoding:0:1",
            "join_encoding:0:2",
            "join_encoding:0:8,4",
        ],
    );
    for (i, label) in [
        "US-ASCII",
        "UTF-8",
        "ASCII-8BIT",
        "Encoding::CompatibilityError",
    ]
    .iter()
    .enumerate()
    {
        assert!(r[i].contains(label))
    }
    for op in ["sprintf", "%"] {
        let lines = [
            "%s:u61:ascii",
            "%s:u61:utf8",
            "%s:u61:bin",
            "%c:i128:ascii",
            "%c:i256:ascii",
        ]
        .map(|f| format!("format_encoding:{op}:{f}"));
        assert_eq!(
            replies("collections", &lines.each_ref().map(String::as_str)),
            [
                "value:[[97], :\"US-ASCII\", true]",
                "value:[[97], :\"UTF-8\", true]",
                "value:[[97], :\"ASCII-8BIT\", true]",
                "value:[[128], :\"ASCII-8BIT\", true]",
                "error:RangeError"
            ]
        )
    }
}
#[test]
fn literal_deletion() {
    assert_eq!(
        replies(
            "encoding",
            &[
                "slice_literal:utf8:u610062:u62",
                "slice_literal:utf8:u610062:u0078",
                "slice_literal:utf8:u610062:u"
            ]
        ),
        [
            "value:[[[98], :\"UTF-8\", true], [[97, 0], :\"UTF-8\", true]]",
            "value:[nil, [[97, 0, 98], :\"UTF-8\", true]]",
            "value:[[[], :\"UTF-8\", true], [[97, 0, 98], :\"UTF-8\", true]]"
        ]
    );
}
#[test]
fn substitution() {
    assert_eq!(
        replies(
            "encoding",
            &[
                "sub_encoding:indexed:match:bin:b:u61",
                "sub_encoding:gsub:empty:ascii:u78:u61",
                "sub_encoding:sub:match:utf8:uc3a978:bff",
                "sub_encoding:indexed:match:ascii:u78:uc3a9"
            ]
        ),
        [
            "value:[[], :\"ASCII-8BIT\", true]",
            "value:[[97, 120, 97], :\"US-ASCII\", true]",
            "error:Encoding::CompatibilityError",
            "value:[[195, 169], :\"UTF-8\", true]"
        ]
    );
}
#[test]
fn join_conversions() {
    assert_eq!(
        replies(
            "encoding",
            &[
                "join_coercion:str:b61:u",
                "join_coercion:ary:b61:u",
                "join_coercion:fallback:b61:u",
                "join_coercion:bad_str:u61:u",
                "join_coercion:bad_ary:u61:u",
                "join_numeric:int:bff:1",
                "join_numeric:boxed_float:bff:1,2"
            ]
        ),
        [
            "value:[[:to_str, :to_str], [[97], :\"ASCII-8BIT\", true]]",
            "value:[[:to_str, :to_str, :to_ary], [[97], :\"US-ASCII\", true]]",
            "value:[[:to_str, :to_str, :to_ary, :to_s], [[97], :\"ASCII-8BIT\", true]]",
            "error:TypeError",
            "error:TypeError",
            "value:[[49], :\"US-ASCII\", true]",
            "value:[[48, 46, 53, 255, 49, 46, 48], :\"ASCII-8BIT\", true]"
        ]
    );
}
#[test]
fn rejected_cut() {
    assert_eq!(
        replies(
            "encoding",
            &[
                "slice_literal:utf8:uc3a9:ba9",
                "slice_literal:bin:bff:uc3a9"
            ]
        ),
        [
            "value:[:\"Encoding::CompatibilityError\", [[195, 169], :\"UTF-8\", true]]",
            "value:[:\"Encoding::CompatibilityError\", [[255], :\"ASCII-8BIT\", true]]"
        ]
    );
}
fn observe(request: &str) -> Vec<String> {
    let lines = replies("state", &[request]);
    let code = suites::standalone(request).unwrap();
    assert_eq!(ruby(&code, &[]), lines);
    lines[0].split('|').map(String::from).collect()
}
#[test]
fn snapshots_and_reproducers() {
    let frozen = observe("array_state:pair:freeze,push,dup,push");
    assert_eq!(frozen.len(), 4);
    assert!(frozen[1].contains("FrozenError"));
    assert!(!frozen[3].contains("Error") && frozen[3].contains("1, 2, 3"));
    assert!(observe("string_state:ascii:bad_replacement")[0].contains("ArgumentError"));
    assert!(!observe("string_state:ascii:valid,bad_replacement")[1].contains("ArgumentError"));
    assert!(observe("hash_state:pair:dup,transform")[1].contains("20"));
    let nested = observe("nested_state:pair:dup,append,detach,append");
    assert!(nested[1].contains("\"ax\"") && nested[3].contains("\"zx\""));
    assert!(suites::standalone("hash_walk:pair:unknown").is_err());
}
#[test]
fn cursors_and_exhaustion() {
    let array = observe("cursor_state:pair:peek,next,next,next,rewind,next");
    assert!(array[3].contains("StopIteration"));
    assert_eq!(array[0], array[5]);
    let copied = observe("cursor_state:single:next,next,copy_next");
    assert_eq!(copied[0], copied[2]);
    let hash = observe("hash_cursor:pair:next,insert,update,next");
    assert!(hash[1].contains("RuntimeError") && hash[3].contains("2, 3"));
    assert!(observe("hash_cursor:pair:next,delete,next")[2].contains("StopIteration"));
}
#[test]
fn live_walks_preserve_the_external_cursor() {
    assert_eq!(
        observe("array_walk:pair:peek,sum,next,next"),
        [
            r#"["1", [1, 2]]"#,
            r#"["1", [1, 0]]"#,
            r#"["1", [1, 0]]"#,
            r#"["0", [1, 0]]"#
        ]
    );
    assert_eq!(
        observe("hash_walk:pair:peek,map,next,next"),
        [
            r#"["[1, 1]", {1 => 1, 2 => 2}]"#,
            r#"["[1, 0]", {1 => 1, 2 => 0}]"#,
            r#"["[1, 1]", {1 => 1, 2 => 0}]"#,
            r#"["[2, 0]", {1 => 1, 2 => 0}]"#
        ]
    );
    let r = observe("hash_walk:pair:insert,insert_after");
    assert!(r[0].contains("RuntimeError") && r[1].contains("3 => 7"));
    assert_eq!(
        observe("hash_indexed:pair:peek_values,inline,next_values,next_values"),
        [
            r#"["[[1, 1], 0]", {1 => 1, 2 => 2}]"#,
            r#"["[[1, 1], [2, 9]]", {1 => 1, 2 => 9}]"#,
            r#"["[[1, 1], 0]", {1 => 1, 2 => 9}]"#,
            r#"["[[2, 9], 1]", {1 => 1, 2 => 9}]"#
        ]
    );
    assert!(observe("hash_indexed:pair:delete")[0].contains("\"[[1, 1]]\""));
    assert!(observe("hash_indexed:pair:insert")[0].contains("RuntimeError"));
    assert!(observe("hash_indexed:pair:stored")[0].contains("[2, 9]"));
}
#[test]
fn fresh_example_reports() {
    use std::os::unix::fs::PermissionsExt;
    let tmp = tempfile::tempdir().unwrap();
    let dir = tmp.path();
    let stub = dir.join("stub");
    fs::write(&stub, "#!/bin/sh\nexit 1\n").unwrap();
    fs::set_permissions(&stub, fs::Permissions::from_mode(0o755)).unwrap();
    fs::create_dir(dir.join("examples")).unwrap();
    fs::write(dir.join("examples/case.rb"), "p 1\n").unwrap();
    fs::write(dir.join("examples/case.txt"), "spinel diff: output-diff\n").unwrap();
    let status = Command::new("bash")
        .arg(concat!(env!("CARGO_MANIFEST_DIR"), "/examples.sh"))
        .current_dir(dir)
        .env("SPINEL", stub)
        .env("REPORTS", dir)
        .env("STRICT", "0")
        .output()
        .unwrap()
        .status;
    assert_eq!(status.code(), Some(2));
}

#[test]
fn boxed_scrub_observes_yields_and_replacement_encoding() {
    let inputs = [
        "scrub_boxed:block:u618062:b3f",
        "scrub_boxed:block:u80:bc3a9",
        "scrub_boxed:nil:b80:bff",
        "scrub_boxed:both:u80:u3f",
    ];
    assert_eq!(
        replies("sequences", &inputs),
        [
            "value:[[97, 63, 98], :\"UTF-8\", true, [[128]]]",
            "error:Encoding::CompatibilityError",
            "value:[[128], :\"ASCII-8BIT\", true, []]",
            "error:ArgumentError",
        ]
    );
}

#[test]
fn numeric_and_shared_string_replies() {
    let r = replies(
        "compatibility",
        &[
            "wide_bits:-1:0:negative:plus",
            "float_clamp:integer:5:1:3:exclusive",
            "float_clamp:float:2:3:1:inclusive",
            "complex_coerce:1:2:0:integer",
            "complex_coerce:1:2:0:float",
            "scanner_edit:uc3a96161:u61616161:4",
            "pread_buffer:u616263:uc3a9:0:-1",
            "wide_bits:2:1:positive:minus",
            "float_clamp:integer:0:0.5:1.5:inclusive",
        ],
    );
    assert_eq!(r[0], "value:[true, true, false, 0]");
    assert_eq!(r[1], "error:ArgumentError");
    assert_eq!(r[2], "error:ArgumentError");
    assert!(r[3].starts_with("value:[[\"float\","));
    assert_eq!(r[4], "error:RangeError");
    assert_eq!(r[5], "value:[3, 4, 4]");
    assert_eq!(r[6], "value:[true, [195, 169], :\"UTF-8\", 0]");
    assert_eq!(r[7], "value:[false, true, false, 0]");
    assert_eq!(r[8], "value:[\"float\", [63, 224, 0, 0, 0, 0, 0, 0]]");
}

#[test]
fn successive_arity_errors_preserve_both_argument_lists() {
    let rows = replies(
        "arity",
        &[
            "call_arity:successive:0:4:8",
            "call_arity:successive:1:7:3",
            "call_arity:raise:0:4:8",
        ],
    );
    assert_eq!(
        rows,
        [
            "value:[4, 8, :ArgumentError, 8, 4, :RuntimeError]",
            "value:[7, 3, :ArgumentError, 3, 7, :RuntimeError]",
            "value:[:RuntimeError, [:first, :second]]",
        ]
    );
}

#[test]
fn dispatch_preserves_side_effects_and_state() {
    let r = replies(
        "dispatch",
        &[
            "pop_flag:queue:1:2,5",
            "pop_flag:array:1:2,5",
            "pop_flag:queue:1:",
            "fetch_binding:hash:3",
            "slice_length:float:u616263:1:1",
            "fill_length:integer:2,5:1:2:9",
            "transform_count:keys:hash:2:5",
            "enum_method:mutate:3,4",
            "io_assignment:lineno:float:3",
        ],
    );
    for (line, expected) in r.iter().zip([
        "[2, 1]",
        "[[5], 1]",
        "ThreadError",
        "[[nil]]",
        "[97, 99]",
        "[2, 9, 9]",
        "ArgumentError",
        "[3, 4]",
        "float",
    ]) {
        assert!(line.contains(expected), "{line} lacks {expected}");
    }
}
#[test]
fn numeric_arguments_and_boundaries() {
    assert_eq!(
        replies("complex_limit", &["compare_limit:lt:7:2:1"]),
        ["error:NoMethodError"]
    );
    let r = replies(
        "boundaries",
        &[
            "nullable_call:clamp:nil:7:1:3",
            "nullable_call:safe:nil:7:1:3",
            "radix:direct:255:16",
            "hex_float:minus:2d30786666",
            "range_member:inclusive:7a:61:61",
        ],
    );
    assert_eq!(
        r,
        [
            "value:[:NoMethodError, [:arg]]",
            "value:[nil, []]",
            r#"value:[["string", [102, 102], "UTF-8"], [:base]]"#,
            r#"value:["float", [192, 111, 224, 0, 0, 0, 0, 0]]"#,
            "value:[false, false, false]",
        ]
    );
}
#[test]
fn string_returns_and_failures_keep_exact_labels() {
    let r = replies(
        "string_edges",
        &[
            "first_join:flat:b:u61:u",
            "escape_label:quote:u61",
            "sub_tail:gsub:b78ff:uc3a9",
            "complement:tr:u6162:u5e61:uc3a9",
            "append_guard:append:bc3a9:uc3a9",
            "scrub_argument:known:u61:u3f",
            "scrub_argument:unknown:uff:u3f",
            "copy_scan:clone:uf09f9982:bc3a9",
        ],
    );
    assert_eq!(
        r,
        [
            r#"value:[[97], :"ASCII-8BIT", true]"#,
            r#"value:[[[97], :"US-ASCII", true], false, [[97], :"UTF-8", true]]"#,
            "error:Encoding::CompatibilityError",
            r#"value:[[[97, 233], :"UTF-8", true], [[97, 98], :"UTF-8", true]]"#,
            r#"value:[:FrozenError, [[195, 169], :"ASCII-8BIT", true]]"#,
            r#"value:[[:argument], [[97], :"UTF-8", true], [[97], :"UTF-8", true]]"#,
            r#"value:[[:argument, :convert], [[63], :"UTF-8", true], [[255], :"UTF-8", false]]"#,
            "error:Encoding::CompatibilityError",
        ]
    );
}

#[test]
fn selection_keeps_compiler_regressions_replayable() {
    let standard = selected_families(&[]).unwrap();
    assert_eq!(standard.len(), 580);
    assert!(standard.contains(&"call_arity"));
    let arity = SUITES.iter().find(|s| s.name == "arity").unwrap();
    assert!(!arity.source().contains("require \"set\""));
    assert!(standard.contains(&"first_join"));
    for family in ["safe_keys", "slice_length", "capture_slice"] {
        assert!(standard.contains(&family), "{family}");
    }
    assert!(!standard.contains(&"comparison_error"));
    assert_eq!(
        selected_families(&["comparison_error".into()]).unwrap(),
        ["comparison_error"]
    );
    assert!(!standard.contains(&"compare_limit"));
    assert_eq!(selected_families(&["--all".into()]).unwrap().len(), 582);
    assert_eq!(
        selected_families(&["compare_limit".into()]).unwrap(),
        ["compare_limit"]
    );
    assert!(selected_families(&["unknown".into()]).is_err());
}

#[test]
fn generated_edges_cover_call_forms() {
    for (family, forms) in [
        ("lazy_limit", "upto downto"),
        ("stored_bound", "inclusive exclusive"),
        ("range_convert", "include member"),
        ("yield_shape", "map find find_index with_index each"),
        ("yield_reply", "with_index each_with_index each break"),
        (
            "deferred_hash",
            "slice cons reverse entry select filter reject",
        ),
        (
            "boxed_walk",
            "each map indexed nil hash_size hash_next hash_each",
        ),
        ("transform_arity", "keys keys_bang values values_bang"),
        ("escape_pipeline", "escape quote"),
        ("escaped_scan", "escape quote unchecked"),
        ("scrub_origin", "setbyte checked_setbyte join copy checked"),
        ("scrub_ascii", "default explicit block"),
        ("pack_target", "m0 m M u"),
        ("mixed_bound", "upper lower"),
        ("array_future", "write delete read"),
        ("hash_future", "write delete read"),
        ("hash_insert", "each each_pair map"),
        ("stored_index", "each map"),
        ("symbol_range", "inclusive exclusive"),
        ("closed_queue", "pop shift array_pop array_shift"),
        (
            "writer_route",
            "method safe send assign line_method line_safe line_send",
        ),
        ("nil_control", "return divide safe"),
        ("boolean_trace", "and or safe"),
        ("unpack_rest", "tail head nested"),
        ("ensure_flow", "return normal raise"),
        ("pattern_guard", "array hash"),
        ("rational_ops", "add sub mul div"),
        ("integer_division", "divmod remainder modulo"),
        ("complex_parts", "add sub mul div"),
        ("float_relation", "compare reverse equal lt"),
        ("calendar", "offset utc seconds"),
        ("stream_offset", "read seek bytes"),
        ("pop_flag", "array queue array_shift queue_shift"),
        ("enum_method", "symbol invalid mutate string enum_for"),
        ("call_arity", "append count raise successive"),
        ("nullable_call", "clamp safe float mask raise write"),
        ("compare_limit", "lt le gt ge upto downto nullable"),
        ("radix", "direct boxed nil two bad"),
        ("range_member", "inclusive exclusive"),
        ("hex_float", "plus minus unsigned"),
        ("slice_length", "float integer array nil bad_index number"),
        ("io_assignment", "lineno pos boxed_pos boxed_lineno"),
        ("fetch_binding", "nil hash ordinary present"),
        ("fill_length", "integer nil boxed float complex"),
        ("transform_count", "keys values valid_keys valid_values"),
        ("first_join", "nested flat nil numeric ascii ascii_tail"),
        ("escape_label", "escape quote ascii"),
        ("sub_tail", "sub gsub stored lookahead"),
        ("append_guard", "boxed append concat mutable"),
        ("complement", "tr tr_s tr! tr_s!"),
        ("copy_scan", "clone dup checked miss binary_miss"),
        ("scrub_argument", "bang known unknown bad raise"),
    ] {
        let rows = draw(family, 200, 730131);
        let actual: HashSet<_> = rows.iter().map(|s| s.split(':').nth(1).unwrap()).collect();
        assert_eq!(actual, forms.split_whitespace().collect(), "{family}");
    }
}

#[test]
fn generated_control_cases_use_fixed_unused_fields() {
    for family in [
        "array_future",
        "hash_future",
        "stream_offset",
        "scrub_origin",
    ] {
        for request in draw(family, 300, 931207) {
            let fields: Vec<_> = request.split(':').collect();
            let op = fields[1];
            match family {
                "array_future" | "hash_future" if op != "write" => {
                    assert_eq!(fields[3], "0", "{request}")
                }
                "stream_offset" if op == "bytes" => assert_eq!(fields[4], "0", "{request}"),
                "scrub_origin" if !op.ends_with("setbyte") => {
                    assert_eq!(fields[3], "1", "{request}")
                }
                _ => {}
            }
        }
    }
}

#[test]
fn cross_operation_contracts() {
    const ASSIGNMENT: &str = r#"value:[["float", [63, 248, 0, 0, 0, 0, 0, 0]], 1]"#;
    let checks: &[(&str, &[(&str, &str)])] = &[
        (
            "chains",
            &[
                (
                    "escape_pipeline:escape:u78:u61:uc3a9",
                    r#"value:[[[233], :"US-ASCII", true], [[233], :"UTF-8", true], true]"#,
                ),
                (
                    "escaped_scan:escape:uc3a9:u80",
                    r#"value:[[195, 169], :"UTF-8", true]"#,
                ),
                ("escaped_scan:unchecked:uc3a9:u80", "error:ArgumentError"),
                ("scrub_origin:setbyte:u61:98", "value:[:TypeError, [98]]"),
                (
                    "scrub_origin:checked_setbyte:u61:98",
                    "value:[:TypeError, [98]]",
                ),
                (
                    "scrub_origin:join:bc3a9:1",
                    r#"value:[[[195, 169], :"ASCII-8BIT", true], [195, 169]]"#,
                ),
                (
                    "scrub_origin:checked:u61:1",
                    r#"value:[[[97], :"UTF-8", true], [97]]"#,
                ),
                ("scrub_origin:copy:u61:1", "value:[:TypeError, [97]]"),
                (
                    "scrub_ascii:default:b80",
                    r#"value:[[[63], :"US-ASCII", true], [], [[128], :"US-ASCII", false]]"#,
                ),
                (
                    "scrub_ascii:block:bc3a9",
                    r#"value:[[[33, 33], :"US-ASCII", true], [[195], [169]], [[195, 169], :"US-ASCII", false]]"#,
                ),
                (
                    "pack_target:m0:u61:b",
                    r#"value:[true, [[89, 81, 61, 61], :"US-ASCII", true]]"#,
                ),
                (
                    "pack_target:m0:b61:uc3a9",
                    r#"value:[true, [[195, 169, 89, 81, 61, 61], :"US-ASCII", true]]"#,
                ),
                (
                    "mixed_bound:upper:9007199254740993:9007199254740993",
                    "value:9007199254740993",
                ),
                (
                    "mixed_bound:lower:9007199254740992:9007199254740993",
                    "value:9007199254740993",
                ),
            ],
        ),
        (
            "walks",
            &[
                (
                    "array_future:write:1,2:9",
                    "value:[[[1, 0], [9, 1]], [1, 9]]",
                ),
                ("array_future:delete:1,2:0", "value:[[[1, 0]], [1]]"),
                (
                    "array_future:read:1,2:0",
                    "value:[[[1, 0], [2, 1]], [1, 2]]",
                ),
                (
                    "hash_future:write:1,2:9",
                    r#"value:[[[0, 1], [1, 9]], ["hash", [[0, 1], [1, 9]]]]"#,
                ),
                (
                    "hash_future:delete:1,2:0",
                    r#"value:[[[0, 1]], ["hash", [[0, 1]]]]"#,
                ),
                (
                    "hash_future:read:1,2:0",
                    r#"value:[[[0, 1], [1, 2]], ["hash", [[0, 1], [1, 2]]]]"#,
                ),
                (
                    "hash_insert:map:1,2:9",
                    r#"value:[:RuntimeError, ["hash", [[0, 1], [1, 2]]]]"#,
                ),
                (
                    "hash_insert:each:1,2:9",
                    r#"value:[:RuntimeError, ["hash", [[0, 1], [1, 2]]]]"#,
                ),
                ("stored_index:map:1,2:9:3", "value:[[1, 9], [1, 9]]"),
                ("stored_index:each:1,2:9:3", "value:[[1, 9], [1, 9]]"),
                (
                    "symbol_range:inclusive:z:x:x",
                    "value:[false, false, false]",
                ),
                ("symbol_range:inclusive:a:z:z", "value:[true, true, true]"),
                (
                    "symbol_range:exclusive:a:z:z",
                    "value:[false, false, false]",
                ),
                ("closed_queue:pop:1:", "value:[:ThreadError, 0, true]"),
                ("closed_queue:shift:0:1,2", "value:[1, 1, true]"),
                ("closed_queue:array_shift:0:1,2", "value:[[], 2, true]"),
            ],
        ),
        (
            "language",
            &[
                ("writer_route:method:1", "value:[1, 1]"),
                ("writer_route:safe:1", ASSIGNMENT),
                ("writer_route:line_method:1", ASSIGNMENT),
                ("writer_route:line_send:1", ASSIGNMENT),
                ("writer_route:line_safe:1", ASSIGNMENT),
                ("writer_route:send:1", "value:[1, 1]"),
                ("writer_route:assign:1", ASSIGNMENT),
                ("nil_control:return:0", "value::early"),
                ("nil_control:divide:0", "error:ZeroDivisionError"),
                ("nil_control:safe:0", "value:nil"),
                ("nil_control:safe:2", "value:2"),
                ("boolean_trace:and:0:7", "value:[false, [:left]]"),
                ("boolean_trace:or:0:7", "value:[7, [:left, :right]]"),
                ("boolean_trace:safe:0:7", "value:[nil, []]"),
                ("unpack_rest:tail:1,2,3", "value:[1, [2], 3]"),
                ("unpack_rest:head:", "value:[[], nil]"),
                ("unpack_rest:nested:1,2", "value:[1, [2], 2]"),
                ("ensure_flow:raise:4", "value:[:caught, [4, :ensure]]"),
                ("ensure_flow:return:4", "value:[:returned, [4, :ensure]]"),
                ("pattern_guard:array:1,2,3:0", "value:[1, [2, 3]]"),
                ("pattern_guard:hash:1,2:0", "value::miss"),
                ("pattern_guard:hash:1,2:2", "value:[1, [2]]"),
            ],
        ),
        (
            "values",
            &[
                ("rational_ops:add:1:2:1:3", "value:[5, 6]"),
                ("rational_ops:div:1:2:0:1", "error:ZeroDivisionError"),
                ("integer_division:divmod:-7:3", "value:[-3, 2]"),
                ("integer_division:modulo:-7:3", "value:2"),
                ("integer_division:remainder:-7:3", "value:-1"),
                ("complex_parts:mul:1:2:3:4", "value:[-5, 10]"),
                ("complex_parts:div:1:2:3:4", "value:[(11/25), (2/25)]"),
                (
                    "float_relation:compare:9007199254740993:9007199254740992",
                    "value:1",
                ),
                (
                    "float_relation:reverse:9007199254740993:9007199254740992",
                    "value:-1",
                ),
                ("calendar:offset:0:3600", "value:[1970, 1, 1, 1, 3600]"),
                ("calendar:utc:0:3600", r#"value:["time", 0, 0, true, 0]"#),
                ("calendar:seconds:0:-19800", "value:[0, 30, 0, 365, 3]"),
                ("stream_offset:read:u616263:1:1", "value:[[98], 2]"),
                ("stream_offset:read:uc3a9:1:1", "value:[[169], 2]"),
                ("stream_offset:read:u:1:1", "value:[nil, 1]"),
                ("stream_offset:seek:u:0:1", "error:Errno::EINVAL"),
                ("stream_offset:bytes:u6162:1:0", "value:[98, 2, true]"),
            ],
        ),
    ];
    for (suite, cases) in checks {
        let inputs = cases.iter().map(|(input, _)| *input).collect::<Vec<_>>();
        let output = replies(suite, &inputs);
        assert_eq!(output.len(), cases.len());
        for ((input, expected), reply) in cases.iter().zip(output) {
            assert_eq!(reply, *expected, "{input}");
        }
    }
}

#[test]
fn stored_limits_observe_construction_and_consumption() {
    assert_eq!(
        replies(
            "limits",
            &[
                "lazy_limit:upto:complex:next:1:1:0",
                "lazy_limit:downto:complex:size:2:1:1",
                "lazy_limit:upto:integer:first:3:5:0",
                "lazy_limit:downto:string:next:4:1:0",
                "stored_bound:inclusive:9007199254740993:9007199254740994",
                "stored_bound:exclusive:9007199254740993:9007199254740992",
                "range_convert:include:98:97:97",
                "range_convert:member:97:100:99",
            ]
        ),
        [
            "value:[:created, :NoMethodError]",
            "value:[:created, :NoMethodError]",
            "value:[:created, 3]",
            "value:[:created, :ArgumentError]",
            "value:[9007199254740993, 9007199254740993, false, 9007199254740993, 9007199254740993]",
            "value:[9007199254740993, 9007199254740993, true, :TypeError, :ArgumentError]",
            "value:[false, 1]",
            "value:[true, 1]",
        ]
    );
}

#[test]
fn generator_steps_keep_their_arity_and_return_value() {
    assert_eq!(
        replies(
            "yields",
            &[
                "yield_shape:with_index:many:4:5",
                "yield_shape:find:many:4:5",
                "yield_shape:each:empty:4:5",
                "yield_reply:with_index:1:2:0",
                "yield_reply:break:3:4:5",
            ]
        ),
        [
            "value:[[:start, 0], [[4, 5], 1]]",
            "value:[4, 5]",
            "value:[[:start], []]",
            "value:[[100, 201], [:ensure]]",
            "value:[[:break, 4, 6], [:ensure]]",
        ]
    );
}

#[test]
fn interpreter_runs_the_source_without_compilation() {
    let dir = tempfile::tempdir().unwrap();
    let source = dir.path().join("sample.rb");
    fs::write(&source, "puts STDIN.gets").unwrap();
    let binary = dir.path().join("unused");
    let mut cmd = worker::prepare("ruby", &source, &binary, true).unwrap();
    let mut pair = worker::Workers::start("ruby", &source, &mut cmd).unwrap();
    pair.send(&["one".into()]).unwrap();
    assert_eq!(pair.read().unwrap(), ("one".into(), "one".into()));
    pair.finish().unwrap();
    assert!(!binary.exists());
}

#[test]
fn deferred_calls_preserve_state_and_arguments() {
    assert_eq!(
        replies(
            "deferred",
            &[
                "deferred_hash:slice:1,2:insert:9:2",
                "deferred_hash:select:1,2:write:9:1",
                "boxed_walk:indexed:1,2:write:7",
                "boxed_walk:hash_each:1,2:read:42",
                "transform_arity:values_bang:nil:1:7:1",
                "transform_arity:keys_bang:hash:1:7:2",
            ]
        ),
        [
            r#"value:[2, [[[0, 1], [1, 2]], [[2, 9]]], ["hash", [[0, 1], [1, 2], [2, 9]]]]"#,
            r#"value:[2, ["hash", [[0, 1], [1, 9]]], ["hash", [[0, 1], [1, 9]]]]"#,
            "value:[[1, 0], [[1, 0], [7, 1]], [1, 0], [1, 7]]",
            r#"value:[:hash_each, :ArgumentError, [], ["hash", [[0, 1], [1, 2]]]]"#,
            "value:[[:transform_values!, [7], true], [:one], nil]",
            r#"value:[:ArgumentError, [:one, :two], ["hash", [[1, 7]]]]"#,
        ]
    );
}

pub(crate) fn check_forms(suite: &str, family: &str, ops: &[&str]) {
    let inputs = draw(family, 160, 1270309);
    let s = SUITES.iter().find(|s| s.name == suite).unwrap();
    let results = ruby(&s.source(), &inputs);
    assert_eq!(results.len(), inputs.len(), "{family}");
    for &op in ops {
        let mut selected = inputs
            .iter()
            .zip(&results)
            .filter(|(input, _)| input.split(':').nth(1) == Some(op));
        assert!(
            selected.any(|(_, value)| value.starts_with("value:") && value != "value:nil"),
            "{family}/{op}"
        );
    }
}

#[test]
fn mutable_key_lookups_observe_only_valid_indexes() {
    let rows = replies(
        "tables",
        &[
            "mutation_lookup:before:8:1:3",
            "mutation_lookup:rehash:8:1:3",
            "mutation_lookup:delete:8:1:3",
        ],
    );
    assert_eq!(
        rows,
        [
            "value:[1, true, nil, 1, [[8]]]",
            "value:[1, true, nil, 1, [[8, 3]]]",
            "value:[nil, false, 1, 0, []]",
        ]
    );
}

#[test]
fn trace_edge_cases_keep_observable_values() {
    let cases = [
        (
            "buffers",
            "encode_choice:valid:3:1:0",
            "value:[\"US-ASCII\", [51, 63]]",
        ),
        (
            "regressions",
            "block_default:bool:4:7:1",
            "value:[false, nil]",
        ),
        (
            "regressions",
            "boolean_order:sort:1:1:0",
            "value:[false, false]",
        ),
        (
            "regressions",
            "indexed_rest:offset:2:4:1",
            "value:[[2, 1], [4, 2]]",
        ),
        (
            "regressions",
            "search_rest:upper:2:4:2",
            "value:[nil, [[3], [4]]]",
        ),
        (
            "regressions",
            "line_limits:nil_limit:2:4:0",
            "value:[[35], 1]",
        ),
    ];
    for (suite, input, expected) in cases {
        assert_eq!(replies(suite, &[input]), [expected], "{input}");
    }
}

#[test]
fn one_stops_after_the_second_match() {
    assert_eq!(
        replies(
            "ordering",
            &["predicate_trace:one:1:2:3", "predicate_trace:one:-2:1:0"]
        ),
        ["value:[false, [1, 2]]", "value:[true, [-2, 1, 0, -2]]"]
    );
}

#[test]
fn guards_preserve_zero_nil_and_rejected_receivers() {
    assert_eq!(
        replies(
            "review_guards",
            &[
                "optional_bigint:or:0:0:1",
                "optional_bigint:and:-7:0:1",
                "transform_receiver:values:1:7:0",
                "transform_receiver:keys:1:7:1",
                "transform_receiver:values:1:7:2",
                "transform_receiver:keys:1:7:3",
                "transform_receiver:values:1:7:4",
            ]
        ),
        [
            "value:[0, 18446744073709551617]",
            "value:[18446744073709551616, nil]",
            "value:[:ok, [7], {1 => 8}]",
            "value:[:transform_keys!, [], nil]",
            "value:[:transform_values!, [], [1, 7]]",
            "value:[:transform_keys!, [], 7]",
            r#"value:[:transform_values!, [], "7"]"#,
        ]
    );
}

#[test]
fn review_selection_and_observations() {
    let selected = selected_families(&["--review".into()]).expect("review selection");
    for (suite, input, expected) in [
        (
            "review_calls",
            "arity_exit:return:1:2:0",
            "value:[:early, [:first, :second, :ensure]]",
        ),
        (
            "review_calls",
            "nullable_exit:safe:1:2:0",
            "value:[nil, [:ensure]]",
        ),
        (
            "review_calls",
            "radix_conversion:integer:-255:1:0",
            r#"value:["-ff", [:base, :convert]]"#,
        ),
        (
            "review_dispatch",
            "captured_key:change:7:1:0",
            "value:[7, []]",
        ),
        (
            "review_dispatch",
            "queue_sequence:queue:3:7:0",
            "value:[[3, 7, 3], 1]",
        ),
        (
            "review_dispatch",
            "slice_effects:mutate:0:1:0",
            r#"value:["a", "bc!", [:index, :length]]"#,
        ),
        (
            "review_bytes",
            "integer_text:decimal:0:1:0",
            r#"value:[[48], "US-ASCII", true]"#,
        ),
        (
            "review_bytes",
            "quoted_bytes:escape:0:1:0",
            r#"value:[[97, 92, 46], "US-ASCII", true, true, [97, 46], "UTF-8"]"#,
        ),
        (
            "review_bytes",
            "complemented_bytes:plain:0:1:0",
            r#"value:[false, [97, 233, 233], "UTF-8", true, true]"#,
        ),
        (
            "review_bytes",
            "scrub_callback:replace:0:1:0",
            "value:[:RuntimeError, [97], 1]",
        ),
        (
            "review_bounds",
            "descending_member:inclusive:0:0:0",
            "value:[false, false, false]",
        ),
        (
            "review_bounds",
            "hex_boundary:subnormal:0:0:0",
            "value:[128, 0, 0, 0, 0, 0, 0, 1]",
        ),
        (
            "review_bounds",
            "clamp_pair:upper:0:0:0",
            "value:[9007199254740993, 9007199254740993, 9007199254740993]",
        ),
        (
            "review_cursors",
            "pending_feed:each:2:1:0",
            "value:[:stop, nil]",
        ),
        (
            "review_cursors",
            "nested_stop:chain:2:1:0",
            "value:[[[0, 2]], 3]",
        ),
        (
            "review_cursors",
            "deferred_size:append:2:1:0",
            "value:[2, 3, :ArgumentError]",
        ),
        (
            "review_yields",
            "indexed_hash:one:2:1:0",
            "value:[[0, 2], [1, 3]]",
        ),
        (
            "review_yields",
            "named_cursor:convert:2:1:0",
            "value:[[:name, :convert], [[2, 0], [1, 1]], 2]",
        ),
    ] {
        assert!(selected.contains(&input.split(':').next().unwrap()));
        assert_eq!(replies(suite, &[input]), [expected], "{input}");
    }
    assert_eq!(selected.len(), 24);
    let standard = selected_families(&[]).unwrap();
    assert!(selected.iter().all(|f| standard.contains(f)));
}

#[test]
fn neighboring_code_preserves_ruby_observations_and_inputs() {
    let suite = |name| {
        SUITES
            .iter()
            .enumerate()
            .find(|(_, s)| s.name == name)
            .unwrap()
    };
    for (base, neighbor, family, op, expected) in [
        (
            "review_context",
            "review_neighbor",
            "map_slices",
            "map",
            "value:[[[0, 2]], [[1, 3]]]",
        ),
        (
            "review_store",
            "review_other_store",
            "typed_store",
            "append",
            r#"value:[":bar", "2", 1]"#,
        ),
    ] {
        let input = format!("{family}:{op}:2:1:0");
        let other = format!("neighbor_{input}");
        assert_eq!(replies(base, &[&input]), [expected]);
        assert_eq!(replies(neighbor, &[&other]), [expected]);
        let (i, a) = suite(base);
        let (j, b) = suite(neighbor);
        let solo = draw(family, 64, a.effective_seed(987, i));
        let paired = draw(&format!("neighbor_{family}"), 64, b.effective_seed(987, j));
        assert_eq!(solo.len(), paired.len());
        assert!(
            solo.iter()
                .zip(&paired)
                .all(|(x, y)| y.strip_prefix("neighbor_") == Some(x.as_str()))
        );
        assert_ne!(a.source(), b.source());
        assert_eq!(ruby(&a.source(), &solo), ruby(&b.source(), &paired));
    }
}

#[test]
fn review_followups_preserve_effects_and_labels() {
    for (suite, request, expected) in [
        (
            "postpack",
            "packed_scrub:uc3a9:u78:m",
            "value:[195, 169, 101, 65, 61, 61, 10]",
        ),
        ("postpack", "packed_match:uc3a9:u78:m", "value:false"),
        ("postpack", "packed_join:uc3a9:u78:m", "value::\"UTF-8\""),
        (
            "postpack",
            "packed_strip:uc3a9:u78:m",
            "value:[195, 169, 101, 65, 61, 61]",
        ),
        ("postpack", "frozen_tags:aff:aff", "error:FrozenError"),
        ("postpack", "frozen_tags:uc3a9:aff", "error:FrozenError"),
        ("feedback", "entry_reply:3:7", "value:[3, nil]"),
        ("hash_guard", "transform_override:5:9", "value:[9, 5]"),
    ] {
        assert_eq!(replies(suite, &[request]), [expected], "{request}");
    }
}

#[test]
fn expanded_workers_match_reference_examples() {
    let cases = [
        (
            "transform_effects",
            "safe_bang_keys:map:nil:1:2",
            r#"value:[nil, [], nil]"#,
        ),
        (
            "transform_effects",
            "safe_bang_keys:raise:nil:2:4",
            r#"value:[nil, [], nil]"#,
        ),
        (
            "transform_effects",
            "safe_bang_keys:raise:one:2:4",
            r#"value:[:ArgumentError, [:argument], ["hash", [[2, 4]]]]"#,
        ),
        (
            "transform_effects",
            "safe_bang_keys:map:two:2:4",
            r#"value:[["hash", [[4, 4], [3, 2]]], [:argument], ["hash", [[4, 4], [3, 2]]]]"#,
        ),
        (
            "transform_effects",
            "mapping_fetch:keys:one:7:5",
            r#"value:[["hash", [[5, 5]]], [], ["hash", [[7, 5]]]]"#,
        ),
        (
            "transform_effects",
            "mapping_fetch:keys!:two:0:2",
            r#"value:[["hash", [[2, 2], [1, 0]]], [], ["hash", [[2, 2], [1, 0]]]]"#,
        ),
        (
            "transform_effects",
            "mapping_steps:convert:two:2:4",
            r#"value:[["hash", [[4, 2]]], [:to_proc, :to_hash, 3], ["hash", [[2, 4], [3, 2]]]]"#,
        ),
        (
            "transform_effects",
            "mapping_steps:convert:nil:2:4",
            r#"value:[:transform_keys, 1, [:to_proc], nil]"#,
        ),
        (
            "transform_effects",
            "mapping_steps:bad:one:4:5",
            r#"value:[:TypeError, [:to_proc, :to_hash], ["hash", [[4, 5]]]]"#,
        ),
        (
            "transform_effects",
            "transform_keywords:values!:nil:7:3",
            r#"value:[:transform_values!, [["hash", [[:x, 7]]]], [:argument], nil]"#,
        ),
        (
            "transform_effects",
            "transform_keywords:values:nil:7:3",
            r#"value:[:transform_values, [["hash", [[:x, 7]]]], [:argument], nil]"#,
        ),
        (
            "transform_effects",
            "transform_keywords:values!:one:7:3",
            r#"value:[:ArgumentError, [:argument], ["hash", [[7, 3]]]]"#,
        ),
        (
            "safe_mapping",
            "safe_keys:nil:1:3",
            r#"value:[nil, [], nil]"#,
        ),
        (
            "safe_mapping",
            "safe_keys:one:4:9",
            r#"value:[["hash", [[9, 9]]], [:argument], ["hash", [[4, 9]]]]"#,
        ),
        (
            "string_keys",
            "packed_key:binary:uc3a9:b78:m",
            "value:[true, true, true, true, true, true]",
        ),
        (
            "string_keys",
            "packed_key:dup:bff:b78:u",
            "value:[true, true, true, true, true, true]",
        ),
        (
            "string_keys",
            "packed_key:edited:b00ff:b00:M",
            "value:[false, false, false, false, false, false]",
        ),
        (
            "string_keys",
            "packed_key:utf8:u61:b0a:m0",
            "value:[true, true, true, true, true, true]",
        ),
        (
            "string_keys",
            "mutable_tags:append:aff:aff",
            "value:[[true, [[255, 255], :\"US-ASCII\", false]], [[255, 255], :\"US-ASCII\", false]]",
        ),
        (
            "string_keys",
            "mutable_tags:append:uc3a9:aff",
            "value:[:\"Encoding::CompatibilityError\", [[195, 169], :\"UTF-8\", true]]",
        ),
        (
            "string_keys",
            "mutable_tags:concat:a61:uc3a9",
            "value:[[true, [[97, 195, 169], :\"UTF-8\", true]], [[97, 195, 169], :\"UTF-8\", true]]",
        ),
        (
            "string_keys",
            "mutable_tags:multi:aff:bff",
            "value:[:\"Encoding::CompatibilityError\", [[255], :\"US-ASCII\", false]]",
        ),
        (
            "string_keys",
            "mutable_tags:plus:a61:aff",
            "value:[[false, [[97, 255], :\"US-ASCII\", false]], [[97], :\"US-ASCII\", true]]",
        ),
        (
            "string_keys",
            "ascii_codepoint:append:u3432:233",
            "value:[[true, [[52, 50, 233], :\"US-ASCII\", false]], [[52, 50, 233], :\"US-ASCII\", false]]",
        ),
        (
            "string_keys",
            "ascii_codepoint:concat:u61:256",
            "value:[:RangeError, [[97], :\"US-ASCII\", true]]",
        ),
        (
            "string_keys",
            "ascii_codepoint:append:u61:127",
            "value:[[true, [[97, 127], :\"US-ASCII\", true]], [[97, 127], :\"US-ASCII\", true]]",
        ),
        (
            "wide_walk",
            "complex_walk:upto:first:1237940039285380274899124224:3:1",
            "value:[:read, :>, (1237940039285380274899124224+0i), [(3+1i)]]",
        ),
        (
            "wide_walk",
            "complex_walk:downto:size:-9223372036854775809:3:0",
            "value:[:read, :<, (-9223372036854775809+0i), [(3+0i)]]",
        ),
        (
            "wide_walk",
            "complex_walk:upto:next:2147483648:-1:-2",
            "value:[:read, :>, (2147483648+0i), [(-1-2i)]]",
        ),
        (
            "wide_walk",
            "complex_walk:downto:first:-9007199254740993:0:0",
            "value:[:read, :<, (-9007199254740993+0i), [(0+0i)]]",
        ),
        (
            "flow_more",
            "hash_windows:slice:delete:2:2:10",
            r#"value:[[[[0, 10], [1, 11]], [[3, 13]]], :done, [[0, 10], [1, 11], [3, 13], [5, 10]]]"#,
        ),
        (
            "flow_more",
            "hash_windows:cons:write:1:2:4",
            r#"value:[[[[0, 4]], [[1, 5]], [[2, 14]], [[3, 7]]], :done, [[0, 4], [1, 5], [2, 14], [3, 7], [5, 4]]]"#,
        ),
        (
            "flow_more",
            "hash_windows:cons:insert:2:4:3",
            r#"value:[[[[0, 3], [1, 4]]], :locked, [[0, 3], [1, 4], [2, 5], [3, 6], [5, 3]]]"#,
        ),
        (
            "flow_more",
            "generator_exit:find:1:5",
            r#"value:[6, [nil, :closed]]"#,
        ),
        (
            "flow_more",
            "generator_exit:map:0:-4",
            r#"value:[:stopped, [:closed]]"#,
        ),
        (
            "flow_more",
            "generator_exit:any:3:7",
            r#"value:[false, [nil, nil, nil, :closed]]"#,
        ),
        (
            "flow_more",
            "indexed_unpack:array:each:4:2",
            r#"value:[[4, 0], [2, 1]]"#,
        ),
        (
            "flow_more",
            "indexed_unpack:hash:map:4:2",
            r#"value:[[[0, 4], 0], [[1, 2], 1]]"#,
        ),
        ("flow_more", "hash_count_item:hit:3:4", r#"value:1"#),
        ("flow_more", "hash_count_item:scalar:3:4", r#"value:0"#),
    ];
    for suite in [
        "transform_effects",
        "safe_mapping",
        "string_keys",
        "wide_walk",
        "flow_more",
    ] {
        let (requests, expected): (Vec<_>, Vec<_>) = cases
            .iter()
            .filter(|(name, _, _)| *name == suite)
            .map(|(_, input, reply)| (*input, *reply))
            .unzip();
        assert!(!requests.is_empty());
        assert_eq!(replies(suite, &requests), expected, "{suite}");
    }
}

#[test]
fn mapped_examples_have_the_expected_answers() {
    let examples = include_str!("../cases/oracles.tsv");
    let mut tested = HashSet::new();
    for suite in SUITES {
        let mut requests = Vec::new();
        let mut expected = Vec::new();
        for line in examples.lines() {
            let mut row = line.splitn(3, '\t');
            if row.next() != Some(suite.name) {
                continue;
            }
            let request = row.next().unwrap();
            let family = request.split(':').next().unwrap();
            assert!(suite.families.contains(&family), "{request}");
            tested.insert(family);
            requests.push(request);
            expected.push(row.next().unwrap());
        }
        if !requests.is_empty() {
            let actual = replies(suite.name, &requests);
            assert_eq!(actual.len(), expected.len(), "{}", suite.name);
            for ((input, a), e) in requests.iter().zip(actual).zip(expected) {
                assert_eq!(a, e, "{input}");
            }
        }
    }
    let targets = include_str!("../cases/new.tsv")
        .lines()
        .map(|s| s.split('\t').nth(1).unwrap())
        .collect::<HashSet<_>>();
    assert_eq!(tested, targets);
}

#[test]
fn compiler_regressions_do_not_block_siblings() {
    let defaults = selected_families(&[]).unwrap();
    for (trigger, neighbor) in [
        ("compare_limit", "radix"),
        ("capture_slice", "capture_span"),
    ] {
        let locate = |name: &str| {
            SUITES
                .iter()
                .enumerate()
                .find(|(_, s)| s.families.contains(&name))
                .unwrap()
        };
        let (i, a) = locate(trigger);
        let (j, b) = locate(neighbor);
        assert_eq!(a.families, &[trigger]);
        assert_ne!(a.name, b.name);
        assert_eq!(a.effective_seed(23, i), b.effective_seed(23, j));
        assert!(defaults.contains(&neighbor));
        assert_eq!(defaults.contains(&trigger), trigger == "capture_slice");
    }
}

#[test]
fn coverage_catalog_matches_registry() {
    let mut registered = HashSet::new();
    for s in SUITES {
        for family in s.families {
            assert!(registered.insert((s.name, *family)));
        }
    }
    for file in [
        include_str!("../cases/old.tsv"),
        include_str!("../cases/new.tsv"),
    ] {
        for line in file.lines() {
            let cols: Vec<_> = line.split('\t').collect();
            assert_eq!(cols.len(), 4);
            assert!(cols.iter().all(|v| !v.is_empty()));
            assert!(registered.remove(&(cols[0], cols[1])), "{line}");
        }
    }
    assert!(registered.is_empty());
}

#[test]
fn adjacent_wide_receivers_are_distinct_keys() {
    let family = "wide_keys";
    let suite = SUITES
        .iter()
        .find(|s| s.families.contains(&family))
        .expect("wide key probe");
    let inputs = draw(family, 1000, 20270102);
    for edge in [
        "9223372036854775810",
        "-9223372036854775810",
        "9007199254740993",
    ] {
        assert!(
            inputs.iter().any(|s| s.contains(&format!(":{edge}:"))),
            "{edge}"
        );
    }
    assert_eq!(
        replies(
            suite.name,
            &["wide_keys:upto:9223372036854775810:9223372036854775811"]
        ),
        ["value:[false, false, -1, 2, 2, 1, 2]"]
    );
}

#[test]
fn missing_builtin_does_not_discard_later_requests() {
    let program = concat!(
        "def run_request(args)\n",
        "  raise NotImplementedError if args.first == 'missing'\n",
        "  42\nend\n",
        "def result_value(value) = value\n",
        include_str!("../lib/worker.rb")
    );
    let replies = ruby(program, &["missing".into(), "next".into()]);
    assert_eq!(replies, ["error:NotImplementedError", "value:42"]);
}
