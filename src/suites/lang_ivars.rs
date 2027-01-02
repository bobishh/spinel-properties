use super::Case;

pub const FAMILIES: &[&str] = &[
    "ivar_presence",
    "ivar_remove",
    "frozen_ivar",
    "allocate_init",
    "copy_hooks",
    "object_compare",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let op = match family {
        "ivar_presence" => c.pick(&["nil", "false", "value", "absent"]),
        "ivar_remove" => "run",
        "frozen_ivar" => c.pick(&["present", "absent"]),
        "allocate_init" => "run",
        "copy_hooks" => c.pick(&["clone", "dup"]),
        "object_compare" => c.pick(&["equal", "same", "distinct"]),
        _ => unreachable!(),
    };
    let a = c.int(-64, 64);
    let b = c.extra(&[a, 0, 1, -1], c.int(-64, 64));
    format!("{op}:{a}:{b}")
}
