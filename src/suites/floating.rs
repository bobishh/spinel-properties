use super::Case;
pub const FAMILIES: &[&str] = &[
    "float_adjacent",
    "float_props",
    "float_sign",
    "float_divmod",
    "float_exact",
    "float_approx",
    "float_parts",
    "float_format",
    "float_coercion",
    "float_power",
    "float_rounding",
    "float_truncate",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let number = || {
        c.extra(
            &[
                "0.0", "-0.0", "-0.5", "2.5", "1e-308", "1e19", "0.125", "-1.75", "1.005",
            ],
            format!("{}.{}", c.int(-300, 300), c.int(1, 999)).as_str(),
        )
        .to_owned()
    };
    let n = c.int(-5, 6);
    format!("{}:{}:{n}", number(), number())
}
