use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_insert",
    "col_erase",
    "col_splice",
    "col_keep",
    "col_map_exit",
    "col_uniq_key",
    "col_compact",
    "col_flatten",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let items = c.numbers(-5, 5, 7);
    let n = if items.is_empty() {
        0
    } else {
        items.split(',').count() as i64
    };
    let pos = || c.pick(&[-n - 2, -n - 1, -n, -1, 0, n / 2, n, n + 2]);
    match family {
        "col_insert" => format!("{items}:{}:{}", pos(), c.int(-9, 9)),
        "col_erase" => format!("{items}:{}", pos()),
        "col_splice" => format!("{items}:{}:{}", pos(), c.int(-1, 8)),
        "col_keep" | "col_map_exit" => format!("{items}:{}", c.int(0, n)),
        "col_uniq_key" => format!("{items}:{}", c.int(1, 6)),
        "col_compact" => format!("{items}:{}", c.pick(&["nil", "false"])),
        "col_flatten" => format!("{items}:{}", c.int(-1, 4)),
        _ => unreachable!(),
    }
}
