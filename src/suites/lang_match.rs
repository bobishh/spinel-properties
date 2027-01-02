use super::Case;

pub const FAMILIES: &[&str] = &[
    "pattern_alias",
    "pattern_or",
    "pattern_error",
    "pattern_protocol_bad",
    "pattern_guard_leak",
    "pattern_class",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "pattern_alias" => "run",
        "pattern_or" => c.pick(&["left", "right", "other"]),
        "pattern_error" => c.pick(&["miss", "hit"]),
        "pattern_protocol_bad" => c.pick(&["bad_keys", "bad_array", "array", "keys"]),
        "pattern_guard_leak" => "run",
        "pattern_class" => "run",
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
