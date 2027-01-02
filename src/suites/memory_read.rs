use super::{Case, wire};
pub const FAMILIES: &[&str] = &[
    "mem_take",
    "mem_buffer",
    "mem_seek",
    "mem_char",
    "mem_unbyte",
    "mem_unchar",
    "mem_lines",
    "mem_each",
    "mem_read_end",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let s = c.pick(&[
        "", "a", "abc", "ß", "éabc", "x\r\nz", "x\n\ny\n", "中\0a", "😸m", "\n", "\n\n", "\0",
    ]);
    format!("{}:{}:{}", wire(s), c.int(-3, 12), c.int(0, 2))
}
