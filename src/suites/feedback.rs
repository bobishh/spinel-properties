use super::Case;

pub const FAMILIES: &[&str] = &["entry_reply"];

pub(super) fn generate(c: &Case, _family: &str) -> String {
    format!("{}:{}", c.int(-64, 64), c.int(-64, 64))
}
