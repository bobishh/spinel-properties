use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "capture_names",
    "capture_span",
    "capture_length",
    "capture_project",
    "capture_equal",
    "capture_source",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let prefix = wire(&c.list(&["é", "x", "中", "🙂", "\0"], 4).concat());
    let body = c.pick(&["a", "b", "ab", "a1", "b2", "ab123"]);
    let op = match family {
        "capture_names" => c.pick(&["first", "last"]),
        "capture_span" => c.pick(&["letter", "digits", "empty"]),
        "capture_length" => c.pick(&["letter", "digits", "empty", "bad"]),
        "capture_project" => c.pick(&["all", "one", "unknown", "optional"]),
        "capture_slice" => return format!("{}:{prefix}:{body}:{}", c.int(-6, 6), c.int(-6, 6)),
        "capture_equal" => c.pick(&["same", "other", "second"]),
        "capture_source" => c.pick(&["append", "clear", "replace"]),
        _ => unreachable!(),
    };
    format!("{op}:{prefix}:{body}")
}
