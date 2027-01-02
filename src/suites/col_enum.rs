use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_tally",
    "col_partition",
    "col_grep",
    "col_memo",
    "col_sum",
    "col_inject",
    "col_to_hash",
    "col_limit",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    if family == "col_tally" {
        return format!(
            "{}:{}:{}",
            c.int(-3, 3),
            c.int(-3, 3),
            c.pick(&["bad", "good"])
        );
    }
    let list = c.numbers(-4, 4, 7);
    match family {
        "col_partition" | "col_memo" | "col_to_hash" => format!("{list}:{}", c.int(0, 7)),
        "col_grep" => format!("{list}:{}:{}", c.int(-4, 4), c.int(-4, 4)),
        "col_sum" => format!("{list}:{}", c.int(-30, 30)),
        "col_inject" => list,
        "col_limit" => format!("{list}:{}", c.int(-2, 9)),
        _ => unreachable!(),
    }
}
