use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "scan_look",
    "scan_search",
    "scan_undo",
    "scan_bytes",
    "scan_reset",
    "scan_groups",
    "scan_full",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let head = c.pick(&["", "ab", "a1", "éa", "\na", "1", "中", "🙂"]);
    let tail = c.list(&["a", "b", "é", "\n", "\0", "1", " "], 6).concat();
    let text = wire(&format!("{head}{tail}"));
    let op = match family {
        "scan_look" => c.pick(&["letter", "number", "multibyte"]),
        "scan_search" => c.pick(&["digit", "word", "line"]),
        "scan_undo" => c.pick(&["hit", "miss", "twice"]),
        "scan_bytes" => c.pick(&["char", "byte"]),
        "scan_reset" => c.pick(&["terminate", "consume"]),
        "scan_groups" => c.pick(&["optional", "repeat"]),
        "scan_full" => c.pick(&["scan", "search"]),
        _ => unreachable!(),
    };
    if family == "scan_full" {
        format!("{op}:{text}:{}:{}", c.coin(), c.coin())
    } else {
        format!("{op}:{text}")
    }
}
