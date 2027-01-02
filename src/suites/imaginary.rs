use super::Case;
pub const FAMILIES: &[&str] = &[
    "cx_conj",
    "cx_coords",
    "cx_power",
    "cx_quo",
    "cx_reduction",
    "cx_real",
    "cx_coerce",
    "cx_equal",
    "cx_text",
    "cx_ops",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let coord = || c.int(-15, 15);
    let imag = if c.coin() { 0 } else { coord() };
    format!(
        "{}:{imag}:{}:{}:{}",
        coord(),
        coord(),
        coord(),
        c.int(-3, 4)
    )
}
