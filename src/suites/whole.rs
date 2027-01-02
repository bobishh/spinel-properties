use super::Case;
pub const FAMILIES: &[&str] = &[
    "int_magnitude",
    "int_parity",
    "int_length",
    "int_order",
    "int_masks",
    "int_digits",
    "int_gcd",
    "int_root",
    "int_repr",
    "int_shift",
    "int_field",
    "int_flags",
];
pub(super) fn generate(c: &Case, family: &str) -> String {
    let edge = 1_i128 << c.pick(&[0, 7, 15, 31, 52, 53, 62, 63, 64, 80, 100]);
    let x = if c.coin() {
        i128::from(c.int(-99999, 99999))
    } else {
        i128::from(c.pick(&[-1, 1])) * edge + i128::from(c.int(-3, 3))
    };
    let y = c.extra(&[0, 1, -1, 2, -7, 16, 1024], c.int(-128, 128));
    let n = match family {
        "int_digits" | "int_repr" => c.extra(&[0, 1, 2, 8, 10, 16, 32, 36, 37], c.int(-2, 36)),
        "int_shift" | "int_field" => c.int(-80, 100),
        _ => c.int(-6, 9),
    };
    format!("{x}:{y}:{n}")
}
