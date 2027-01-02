use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_overlap",
    "col_range_cover",
    "col_reverse",
    "col_stride",
    "col_extremes",
    "col_range_count",
    "col_range_set",
    "col_range_eq",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let a = c.int(-5, 5);
    let b = c.int(-5, 5);
    let bound = || c.pick(&["open", "closed"]);
    let edge = bound();
    match family {
        "col_overlap" | "col_range_cover" => format!(
            "{a}:{b}:{edge}:{}:{}:{}",
            c.pick(&[a, b, b + 1, c.int(-6, 6)]),
            c.int(-6, 6),
            bound()
        ),
        "col_reverse" => format!("{a}:{b}:{edge}:{}", c.int(0, 11)),
        "col_stride" => format!("{a}:{b}:{edge}:{}", c.pick(&[-3, -2, -1, 1, 2, 3])),
        "col_extremes" => format!("{a}:{b}:{edge}:{}", c.int(-1, 12)),
        "col_range_count" => format!("{a}:{b}:{edge}:{}", c.int(-5, 5)),
        "col_range_set" => format!("{a}:{b}:{edge}:{}", c.int(1, 4)),
        "col_range_eq" => format!("{a}:{b}:{edge}:{}", bound()),
        _ => unreachable!(),
    }
}
