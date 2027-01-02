use super::Case;

pub const FAMILIES: &[&str] = &[
    "prepend_layers",
    "include_diamond",
    "extended_class",
    "lexical_constant",
    "const_local",
    "module_copy",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "prepend_layers" => "run",
        "include_diamond" => "run",
        "extended_class" => "run",
        "lexical_constant" => "run",
        "const_local" => c.pick(&["inherit", "local"]),
        "module_copy" => "run",
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
