use super::Case;

pub const FAMILIES: &[&str] = &[
    "post_boundary",
    "nested_formal",
    "keyword_order",
    "reject_keywords",
    "dependent_defaults",
    "keyword_cast",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "post_boundary" => c.pick(&["two", "empty", "one", "many"]),
        "nested_formal" => c.pick(&["long", "short", "scalar"]),
        "keyword_order" => c.pick(&["overlap", "separate"]),
        "reject_keywords" => c.pick(&["positional", "empty", "reject"]),
        "dependent_defaults" => c.pick(&["omit", "middle", "keyword", "last"]),
        "keyword_cast" => c.pick(&["ok", "bad"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
