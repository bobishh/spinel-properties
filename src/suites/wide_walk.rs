use super::Case;

pub const FAMILIES: &[&str] = &["complex_walk"];

pub(super) fn generate(c: &Case, _family: &str) -> String {
    let op = c.pick(&["upto", "downto"]);
    let read = c.pick(&["first", "next", "size"]);
    let edge = 1_i128 << c.pick(&[31, 53, 62, 63, 64, 90]);
    let start = (if c.coin() { edge } else { -edge }) + i128::from(c.int(-3, 3));
    let real = c.int(-6, 6);
    let imag = c.int(-2, 2);
    format!("{op}:{read}:{start}:{real}:{imag}")
}
