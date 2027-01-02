use super::Case;
pub const FAMILIES: &[&str] = &[
    "err_copy",
    "err_trace",
    "err_equal",
    "err_key",
    "err_method",
    "err_cause",
    "err_stop",
];
pub(super) fn generate(c: &Case, family: &str) -> String {
    let n = match family {
        "rec_index" | "rec_values" => c.int(-4, 4),
        _ => c.int(0, 16),
    };
    format!("{}:{}:{n}", c.int(-128, 128), c.int(-40, 100))
}
