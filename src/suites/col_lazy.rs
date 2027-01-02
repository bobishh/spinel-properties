use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_lflat",
    "col_luniq",
    "col_lzip",
    "col_ltake",
    "col_ldrop",
    "col_lfilter",
    "col_lindex",
    "col_lgrep",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let xs = c.numbers(-4, 4, 7);
    match family {
        "col_lflat" | "col_lfilter" => format!("{xs}:{}", c.int(0, 8)),
        "col_luniq" => format!("{xs}:{}", c.int(1, 4)),
        "col_lzip" => format!("{xs}:{}:{}", c.numbers(-4, 4, 5), c.int(-8, 8)),
        "col_ltake" | "col_ldrop" => format!("{xs}:{}", c.int(-3, 3)),
        "col_lindex" => format!("{xs}:{}:{}", c.int(-4, 4), c.int(-8, 8)),
        "col_lgrep" => format!("{xs}:{}:{}", c.int(-4, 4), c.int(-4, 4)),
        _ => unreachable!(),
    }
}
