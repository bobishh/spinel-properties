use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "symbol_identity",
    "symbol_order",
    "symbol_case",
    "symbol_carry",
    "symbol_match",
    "symbol_slice",
    "txt_symbol_proc",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let name = || {
        wire(c.pick(&[
            "aZ", "Z9", "ß", "Σ", "aé", "a\0b", "", "A1", "foo?", "x=", "z", "中", "a2",
        ]))
    };
    match family {
        "symbol_identity" => format!("copy:{}", name()),
        "symbol_order" => format!("{}:{}", name(), name()),
        "symbol_case" => format!(
            "{}:{}",
            c.pick(&["upper", "lower", "title", "swap", "ascii"]),
            name()
        ),
        "symbol_carry" => format!("{}:{}", c.pick(&["9", "z", "!", "Z9", ""]), name()),
        "symbol_match" => format!(
            "{}:{}:{}",
            c.pick(&["match", "predicate", "operator"]),
            name(),
            c.int(-4, 4)
        ),
        "symbol_slice" => format!(
            "{}:{}:{}",
            c.pick(&["index", "range", "capture"]),
            name(),
            c.int(-4, 4)
        ),
        "txt_symbol_proc" => format!(
            "{}:{}:{}",
            c.pick(&["slice", "plus", "missing", "upper"]),
            name(),
            c.int(-5, 5)
        ),
        _ => unreachable!(),
    }
}
