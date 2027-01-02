use super::Case;
pub const FAMILIES: &[&str] = &[
    "rec_members",
    "rec_index",
    "rec_key",
    "rec_values",
    "rec_pairs",
    "rec_conversion",
    "rec_match",
    "rec_equal",
    "rec_copy",
];
pub(super) fn generate(c: &Case, family: &str) -> String {
    let n = match family {
        "rec_index" | "rec_values" => c.int(-4, 4),
        _ => c.int(0, 16),
    };
    format!("{}:{}:{n}", c.int(-128, 128), c.int(-40, 100))
}
