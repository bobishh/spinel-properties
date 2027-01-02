use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_shift",
    "col_lookup",
    "col_compact_hash",
    "col_hash_pair",
    "col_hash_flat",
    "col_hash_order",
    "col_hash_copy",
    "col_hash_drop",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let a = c.int(-8, 8);
    let b = c.int(-8, 8);
    match family {
        "col_shift" | "col_lookup" | "col_hash_copy" => format!("{a}:{b}"),
        "col_compact_hash" => format!("{a}:{}", c.pick(&["nil", "keep"])),
        "col_hash_pair" => format!("{a}:{b}:{}", c.pick(&[a, b, a + 1])),
        "col_hash_flat" => format!("{a}:{b}:{}", c.int(-1, 4)),
        "col_hash_order" => format!("{a}:{b}:{}", c.pick(&["same", "more", "less", "conflict"])),
        "col_hash_drop" => format!("{a}:{b}:{}", c.int(0, 2)),
        _ => unreachable!(),
    }
}
