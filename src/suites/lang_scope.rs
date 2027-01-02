use super::Case;

pub const FAMILIES: &[&str] = &[
    "block_locals",
    "argument_capture",
    "implicit_it",
    "numbered_params",
    "lexical_self",
    "class_variable",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "block_locals" => "run",
        "argument_capture" => "run",
        "implicit_it" => c.pick(&["nested", "local"]),
        "numbered_params" => "run",
        "lexical_self" => "run",
        "class_variable" => "run",
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
