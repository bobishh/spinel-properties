use super::Case;

pub const FAMILIES: &[&str] = &[
    "col_set_add",
    "col_set_del",
    "col_set_merge",
    "col_set_sub",
    "col_set_map",
    "col_set_select",
    "col_set_cmp",
    "col_set_flat",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let items = || c.numbers(-3, 3, 7);
    match family {
        "col_set_add" | "col_set_del" => format!("{}:{}", items(), c.int(-3, 3)),
        "col_set_merge" | "col_set_sub" | "col_set_cmp" | "col_set_flat" => {
            format!("{}:{}", items(), items())
        }
        "col_set_map" | "col_set_select" => format!("{}:{}", items(), c.int(1, 4)),
        _ => unreachable!(),
    }
}
