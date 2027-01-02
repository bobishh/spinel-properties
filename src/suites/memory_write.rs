use super::{Case, wire};
pub const FAMILIES: &[&str] = &[
    "mem_overwrite",
    "mem_truncate",
    "mem_bytes",
    "mem_print",
    "mem_replace",
    "mem_close",
    "mem_clone",
    "mem_append",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let s = c.pick(&[
        "", "a", "abc", "ß", "éabc", "x\r\nz", "x\n\ny\n", "中\0a", "😸m", "\n", "\n\n", "\0",
    ]);
    format!("{}:{}:{}", wire(s), c.int(-3, 12), c.int(0, 2))
}
