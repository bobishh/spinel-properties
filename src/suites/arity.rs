use super::Case;

pub const FAMILIES: &[&str] = &["call_arity"];

pub(super) fn generate(c: &Case, _: &str) -> String {
    let op = c.pick(&["raise", "append", "count", "successive"]);
    format!("{op}:{}:{}:{}", c.int(0, 1), c.int(0, 127), c.int(0, 127))
}
