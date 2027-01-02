use super::Case;

pub const FAMILIES: &[&str] = &[
    "unbound_apply",
    "method_origin",
    "method_parent",
    "method_signature",
    "method_block",
    "public_lookup",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "unbound_apply" => c.pick(&["call", "bind", "wrong"]),
        "method_origin" => c.pick(&["alias", "direct"]),
        "method_parent" => "run",
        "method_signature" => c.pick(&["rest", "default"]),
        "method_block" => "run",
        "public_lookup" => c.pick(&["bound", "private", "public"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
