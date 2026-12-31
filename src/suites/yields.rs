use super::Case;

pub const FAMILIES: &[&str] = &["yield_shape", "yield_reply"];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let value = || c.int(-99, 99);
    match family {
        "yield_shape" => {
            let op = c.pick(&["map", "find", "find_index", "with_index", "each"]);
            let shape = c.pick(&["empty", "one", "array", "many"]);
            let a = if shape == "empty" { 0 } else { value() };
            let b = if matches!(shape, "array" | "many") {
                value()
            } else {
                0
            };
            format!("{op}:{shape}:{a}:{b}")
        }
        "yield_reply" => {
            let op = c.pick(&["with_index", "each_with_index", "each", "break"]);
            let offset = if matches!(op, "with_index" | "break") {
                c.int(-10, 10)
            } else {
                0
            };
            format!("{op}:{}:{}:{offset}", value(), value())
        }
        _ => unreachable!(),
    }
}
