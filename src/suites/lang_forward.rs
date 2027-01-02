use super::Case;

pub const FAMILIES: &[&str] = &[
    "leading_forward",
    "anonymous_args",
    "super_reassign",
    "super_block_mask",
    "missing_dispatch",
    "send_arity",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "leading_forward" => c.pick(&["full", "simple"]),
        "anonymous_args" => c.pick(&["block", "none"]),
        "super_reassign" => "run",
        "super_block_mask" => c.pick(&["replace", "pass", "hide"]),
        "missing_dispatch" => c.pick(&["block", "plain"]),
        "send_arity" => c.pick(&["absent", "private", "send"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
