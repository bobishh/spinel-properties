use super::{Case, wire};
pub const FAMILIES: &[&str] = &[
    "slice_length",
    "pop_flag",
    "io_assignment",
    "fetch_binding",
    "enum_method",
    "fill_length",
    "transform_count",
    "call_arity",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "slice_length" => {
            let op = c.pick(&["float", "integer", "array", "nil", "bad_index", "number"]);
            let s = c.list(&["a", "é", "🙂", "\0", "b"], 10).concat();
            format!("{op}:{}:{}:{}", wire(&s), c.int(-11, 11), c.int(-2, 12))
        }
        "pop_flag" => {
            // An Integer, including zero, is always truthy for Queue#pop.
            let op = c.pick(&["queue", "array", "queue_shift", "array_shift"]);
            format!("{op}:{}:{}", c.int(-1, 10), c.numbers(-100, 100, 8))
        }
        "io_assignment" => {
            let op = c.pick(&["lineno", "pos", "boxed_pos", "boxed_lineno"]);
            let kind = c.pick(&["float", "nil", "integer"]);
            format!(
                "{op}:{kind}:{}",
                if kind == "nil" { 0 } else { c.int(0, 4095) }
            )
        }
        "fetch_binding" => {
            let op = c.pick(&["hash", "nil", "present", "ordinary"]);
            format!(
                "{op}:{}",
                if op == "nil" {
                    0
                } else {
                    c.int(-100000, 100000)
                }
            )
        }
        "enum_method" => {
            let op = c.pick(&["mutate", "invalid", "symbol", "string", "enum_for"]);
            format!("{op}:{}", c.numbers(-100, 100, 8))
        }
        "fill_length" => {
            let op = c.pick(&["integer", "float", "nil", "complex", "boxed"]);
            format!(
                "{op}:{}:{}:{}:{}",
                c.numbers(-100, 100, 8),
                c.int(-10, 10),
                c.int(-2, 10),
                c.int(-100, 100)
            )
        }
        "transform_count" => {
            let op = c.pick(&["keys", "values", "valid_keys", "valid_values"]);
            let kind = c.pick(&["hash", "nil"]);
            format!("{op}:{kind}:{}:{}", c.int(-100, 100), c.int(-100, 100))
        }
        "call_arity" => {
            let op = c.pick(&["raise", "append", "count"]);
            format!("{op}:{}:{}:{}", c.int(0, 1), c.int(0, 127), c.int(0, 127))
        }
        _ => unreachable!(),
    }
}
