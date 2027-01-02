use super::Case;

pub const FAMILIES: &[&str] = &[
    "rescue_identity",
    "rescue_context",
    "rescue_target",
    "yield_escape",
    "uncaught_payload",
    "defined_yield",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "rescue_identity" => c.pick(&["cause", "none"]),
        "rescue_context" => "run",
        "rescue_target" => c.pick(&["raise", "ok"]),
        "yield_escape" => c.pick(&["break", "next"]),
        "uncaught_payload" => c.pick(&["missing", "found"]),
        "defined_yield" => c.pick(&["block", "nil", "none"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
