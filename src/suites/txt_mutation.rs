use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "edit_insert",
    "edit_prefix",
    "edit_ending",
    "edit_capture",
    "edit_succ",
    "edit_charset",
    "edit_reverse",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let text = wire(
        &c.list(&["a", "ab", "x", "é", "中", "\0", " ", "\n", "1"], 8)
            .concat(),
    );
    match family {
        "edit_insert" => format!(
            "{}:{text}:{}",
            c.int(-11, 11),
            c.pick(&["u", "u00", "uc3a9", "bff"])
        ),
        "edit_prefix" => format!(
            "{}:{text}:{}",
            c.pick(&["prefix", "suffix"]),
            c.pick(&["u", "u61", "uc3a9", "u00", "u6162"])
        ),
        "edit_ending" => format!(
            "{}:{text}:{}",
            c.pick(&["default", "paragraph", "custom"]),
            c.pick(&["u0a", "u0d", "u0d0a", "u0a0a", "u78"])
        ),
        "edit_capture" => format!("{}:{text}:{}", c.int(-3, 3), c.pick(&["u", "u21", "uc3a9"])),
        "edit_succ" => format!(
            "{}:{text}:{}",
            c.pick(&["succ", "next"]),
            c.pick(&["Z9", "zz!", "09", "a-Z", "9z", ""])
        ),
        "edit_charset" => format!("{}:{text}", c.pick(&["normal", "negate", "range"])),
        "edit_reverse" => format!("{}:{text}", c.pick(&["binary", "text"])),
        _ => unreachable!(),
    }
}
