use super::Case;
pub const FAMILIES: &[&str] = &[
    "rat_norm",
    "rat_recip",
    "rat_parts",
    "rat_rnd",
    "rat_trunc",
    "rat_approx",
    "rat_coerce",
    "rat_cmp",
    "rat_ops",
    "rat_string",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let numerator = || c.int(-1000, 1000);
    let den = || c.pick(&[-100, -15, -7, -3, -1, 1, 2, 5, 10, 13, 32, 99]);
    format!(
        "{}:{}:{}:{}:{}",
        numerator(),
        den(),
        numerator(),
        den(),
        c.int(-3, 4)
    )
}
