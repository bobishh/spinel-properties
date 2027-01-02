use super::Case;

pub const FAMILIES: &[&str] = &["wide_keys", "wide_parts"];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = c.pick(&["upto", "downto"]);
    let edge = 1_i128 << c.pick(&[53, 62, 63, 64, 90]);
    let start = (edge + i128::from(c.int(-3, 3))) * if c.coin() { 1 } else { -1 };
    match family {
        "wide_keys" => format!("{op}:{start}:{}", start + c.pick(&[-1, 0, 1, 1])),
        "wide_parts" => format!("{op}:{start}:{}", c.int(-3, 3)),
        _ => unreachable!(),
    }
}
