use super::Case;

pub const FAMILIES: &[&str] = &["deferred_hash", "boxed_walk", "transform_arity"];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let data = || format!("{},{}", c.int(-99, 99), c.int(-99, 99));
    match family {
        "deferred_hash" => {
            let op = c.pick(&[
                "slice", "cons", "reverse", "entry", "select", "filter", "reject",
            ]);
            let edit = c.pick(&["write", "insert", "delete", "clear", "read"]);
            let value = if matches!(edit, "write" | "insert") {
                c.int(100, 200)
            } else {
                0
            };
            let n = if matches!(op, "slice" | "cons") {
                c.int(0, 4)
            } else {
                1
            };
            format!("{op}:{}:{edit}:{value}:{n}", data())
        }
        "boxed_walk" => {
            let op = c.pick(&[
                "each",
                "map",
                "indexed",
                "nil",
                "hash_size",
                "hash_next",
                "hash_each",
            ]);
            let (edit, value) = match op {
                "hash_size" | "hash_next" | "hash_each" => ("read", c.int(-99, 99)),
                "nil" => ("read", 0),
                _ => match c.pick(&["write", "delete", "read"]) {
                    "write" => ("write", c.int(100, 200)),
                    edit => (edit, 0),
                },
            };
            format!("{op}:{}:{edit}:{value}", data())
        }
        "transform_arity" => format!(
            "{}:{}:{}:{}:{}",
            c.pick(&["keys", "keys_bang", "values", "values_bang"]),
            c.pick(&["nil", "hash"]),
            c.int(-99, 99),
            c.int(-99, 99),
            c.int(0, 2)
        ),
        _ => unreachable!(),
    }
}
