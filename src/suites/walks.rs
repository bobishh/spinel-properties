use super::Case;
pub const FAMILIES: &[&str] = &[
    "array_future",
    "hash_future",
    "hash_insert",
    "stored_index",
    "symbol_range",
    "closed_queue",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let data = || format!("{},{}", c.int(-99, 99), c.int(-99, 99));
    let replacement = || c.int(100, 200);
    match family {
        "array_future" | "hash_future" => {
            let op = c.pick(&["write", "delete", "read"]);
            let items = data();
            let value = if op == "write" { replacement() } else { 0 };
            format!("{op}:{items}:{value}")
        }
        "hash_insert" => format!(
            "{}:{}:{}",
            c.pick(&["map", "each", "each_pair"]),
            data(),
            replacement()
        ),
        "stored_index" => format!(
            "{}:{}:{}:{}",
            c.pick(&["map", "each"]),
            data(),
            replacement(),
            c.int(-10, 10)
        ),
        "symbol_range" => {
            let letter = || (b'a' + c.int(0, 25) as u8) as char;
            let a = letter();
            let b = letter();
            let x = c.pick(&[a, b, b, letter()]);
            format!("{}:{a}:{b}:{x}", c.pick(&["inclusive", "exclusive"]))
        }
        "closed_queue" => format!(
            "{}:{}:{}",
            c.pick(&["pop", "shift", "array_pop", "array_shift"]),
            c.int(-1, 5),
            c.numbers(-100, 100, 5)
        ),
        _ => unreachable!(),
    }
}
