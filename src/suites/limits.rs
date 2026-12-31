use super::Case;

pub const FAMILIES: &[&str] = &["lazy_limit", "stored_bound", "range_convert"];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "lazy_limit" => {
            let op = c.pick(&["upto", "downto"]);
            let kind = c.pick(&["integer", "complex", "string"]);
            let read = c.pick(&["first", "next", "size"]);
            let start = c.int(-50, 50);
            let limit = start + c.int(-16, 16);
            let imag = if kind == "complex" { c.int(-3, 3) } else { 0 };
            format!("{op}:{kind}:{read}:{start}:{limit}:{imag}")
        }
        "stored_bound" => {
            let op = c.pick(&["inclusive", "exclusive"]);
            let base = 1_i64 << c.pick(&[31, 52, 53, 54, 60]);
            let bound = base + c.int(-64, 64);
            let input = bound + c.int(-12, 12);
            format!("{op}:{bound}:{input}")
        }
        "range_convert" => {
            let op = c.pick(&["include", "member"]);
            let a = c.int(32, 126);
            let b = c.int(32, 126);
            let item = c.extra(&[a, b, b], c.int(32, 126));
            format!("{op}:{a}:{b}:{item}")
        }
        _ => unreachable!(),
    }
}
