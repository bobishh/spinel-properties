use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_union",
    "col_except",
    "col_intersection",
    "col_assoc",
    "col_fetch",
    "col_zip",
    "col_rindex",
    "col_index_int",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let list = || c.numbers(-3, 3, 6);
    match family {
        "col_union" | "col_except" | "col_intersection" => {
            format!("{}:{}:{}", list(), list(), list())
        }
        "col_assoc" => format!("{}:{}:{}", c.int(-2, 2), c.int(-2, 2), c.int(-2, 2)),
        "col_fetch" => format!("{}:{}:{}", list(), c.int(-7, 7), c.int(-7, 7)),
        "col_zip" => format!("{}:{}:{}:{}", list(), list(), list(), c.int(0, 6)),
        "col_rindex" => format!("{}:{}", list(), c.int(-3, 3)),
        "col_index_int" => format!("{}:{}:{}", list(), c.int(-7, 7), c.pick(&["ok", "bad"])),
        _ => unreachable!(),
    }
}
