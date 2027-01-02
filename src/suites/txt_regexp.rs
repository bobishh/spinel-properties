use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "regexp_union",
    "regexp_flags",
    "regexp_compare",
    "regexp_predicate",
    "regexp_window",
    "regexp_scan",
    "regexp_replace",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let text = wire(
        &c.list(&["a", "A", "b", "a1", "é", "中", "\0", ".", "*", "\n"], 9)
            .concat(),
    );
    match family {
        "regexp_union" => format!(
            "{}:{text}",
            c.pick(&[".", "*", "a", "a1", "[", "?", "é", ""])
        ),
        "regexp_flags" => format!(
            "{}:{}",
            c.pick(&["a.b", "é", "[a-z]", "(a)", "a b"]),
            c.pick(&[0, 1, 2, 4, 5])
        ),
        "regexp_compare" => format!(
            "{}:{}",
            c.pick(&["same", "flags", "source"]),
            c.pick(&["a", "b.", "[a]", "é"])
        ),
        "regexp_predicate" => format!("{}:{text}:{}", c.pick(&["case", "normal"]), c.int(-10, 10)),
        "regexp_window" => format!("{}:{text}:{}", c.pick(&["forward", "back"]), c.int(-12, 12)),
        "regexp_scan" => format!("{}:{text}", c.pick(&["empty", "look", "word"])),
        "regexp_replace" => format!("{}:{text}", c.pick(&["all", "first"])),
        _ => unreachable!(),
    }
}
