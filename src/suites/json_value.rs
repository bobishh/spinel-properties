use super::{Case, wire};
pub const FAMILIES: &[&str] = &[
    "json_text",
    "json_arrays",
    "json_symbols",
    "json_frozen",
    "json_ascii",
    "json_nesting",
    "json_invalid",
    "json_pretty",
];
pub(super) fn generate(c: &Case, family: &str) -> String {
    let s = if family == "json_invalid" {
        c.pick(&[
            "true",
            "false",
            "null",
            "09",
            "-0",
            "0.12",
            "[]",
            "[",
            "{\"x\":}",
            "[1,]",
            "NaN",
            "[]x",
            "\"hello\"",
            "",
            "[[2]]",
        ])
    } else {
        c.pick(&[
            "", "a", "é", "中", "😸", "x\0y", "\n", "a\tb", "\\", "\"", "/", "a\r\nb",
        ])
    };
    format!("{}:{}", wire(s), c.int(-5, 12))
}
