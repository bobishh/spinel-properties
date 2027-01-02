use super::Case;

pub const FAMILIES: &[&str] = &[
    "hash_windows",
    "generator_exit",
    "indexed_unpack",
    "hash_count_item",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let value = || c.int(-64, 64);
    match family {
        "hash_windows" => {
            let op = c.pick(&["slice", "cons"]);
            let edit = c.pick(&["delete", "write", "insert"]);
            let width = c.int(1, 3);
            // Four input pairs. Edit an unvisited key, or try a fresh key.
            let key = if edit == "insert" { 4 } else { c.int(width, 3) };
            format!("{op}:{edit}:{width}:{key}:{}", value())
        }
        "generator_exit" => {
            let op = c.pick(&["find", "any", "map"]);
            format!("{op}:{}:{}", c.int(0, 3), value())
        }
        "indexed_unpack" => {
            let source = c.pick(&["array", "hash"]);
            let op = c.pick(&["each", "map", "next"]);
            format!("{source}:{op}:{}:{}", value(), value())
        }
        "hash_count_item" => {
            let op = c.pick(&["hit", "miss", "scalar"]);
            format!("{op}:{}:{}", value(), value())
        }
        _ => unreachable!(),
    }
}
