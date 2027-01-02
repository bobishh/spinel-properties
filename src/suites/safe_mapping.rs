use super::Case;

pub const FAMILIES: &[&str] = &["safe_keys"];

pub(super) fn generate(c: &Case, _family: &str) -> String {
    format!(
        "{}:{}:{}",
        c.pick(&["nil", "one"]),
        c.int(-64, 64),
        c.int(-64, 64)
    )
}
