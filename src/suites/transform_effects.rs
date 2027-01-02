use super::Case;

pub const FAMILIES: &[&str] = &[
    "safe_bang_keys",
    "mapping_fetch",
    "mapping_steps",
    "transform_keywords",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let mode = match family {
        "safe_bang_keys" => c.pick(&["map", "raise"]),
        "mapping_fetch" => c.pick(&["keys", "keys!"]),
        "mapping_steps" => c.pick(&["convert", "bad"]),
        "transform_keywords" => c.pick(&["values", "values!"]),
        _ => unreachable!(),
    };
    let shape = if family == "mapping_fetch" {
        c.pick(&["empty", "one", "two"])
    } else {
        c.pick(&["nil", "empty", "one", "two"])
    };
    let key = c.int(-64, 64);
    let other = c.pick(&[key, key + 1, c.int(-64, 64)]);
    format!("{mode}:{shape}:{key}:{other}")
}
