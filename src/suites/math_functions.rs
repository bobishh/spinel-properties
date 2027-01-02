use super::Case;
pub const FAMILIES: &[&str] = &[
    "math_sin",
    "math_inv",
    "math_tanh",
    "math_hyper",
    "math_ihyp",
    "math_error",
    "math_gamma",
    "math_lgamma",
    "math_tan",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let number = || {
        if c.coin() {
            c.pick(&[
                "-0.0",
                "0.0",
                "1.0",
                "-1.0",
                "1e-310",
                "1.00000001",
                "1e100",
                "-1e-12",
                "0.5",
                "1.5",
                "-0.5",
                "-2.0",
                "720",
            ])
            .to_owned()
        } else {
            format!("{}.{}", c.int(-16, 16), c.int(0, 9999))
        }
    };
    format!("{}:{}:{}", number(), number(), c.int(-1024, 1024))
}
