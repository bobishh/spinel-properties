use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_chunks",
    "col_after",
    "col_chunk_key",
    "col_cycle",
    "col_choose",
    "col_permute",
    "col_multi",
    "col_power",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "col_chunks" | "col_after" | "col_chunk_key" => {
            format!("{}:{}", c.numbers(-4, 4, 8), c.int(-3, 3))
        }
        "col_cycle" => format!("{}:{}:{}", c.numbers(-3, 3, 5), c.int(0, 4), c.int(0, 10)),
        "col_choose" | "col_permute" | "col_multi" | "col_power" => {
            format!("{}:{}", c.numbers(-2, 2, 3), c.int(0, 4))
        }
        _ => unreachable!(),
    }
}
