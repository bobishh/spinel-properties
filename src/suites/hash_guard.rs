use super::Case;

pub const FAMILIES: &[&str] = &["transform_override"];

pub(super) fn generate(c: &Case, _family: &str) -> String {
    format!("{}:{}", c.int(-64, 64), c.int(-64, 64))
}
