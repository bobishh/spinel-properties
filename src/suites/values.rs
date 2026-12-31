use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "rational_ops",
    "integer_division",
    "complex_parts",
    "float_relation",
    "calendar",
    "stream_offset",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let n = || c.int(-64, 64);
    match family {
        "rational_ops" | "complex_parts" => {
            let op = c.pick(&["add", "sub", "mul", "div"]);
            format!("{op}:{}:{}:{}:{}", n(), n(), n(), n())
        }
        "integer_division" => format!(
            "{}:{}:{}",
            c.pick(&["divmod", "remainder", "modulo"]),
            c.int(-100000, 100000),
            n()
        ),
        "float_relation" => {
            let x = c.pick(&[0i64, 1 << 31, 1 << 53, -(1 << 53), 1 << 54]) + n();
            format!(
                "{}:{x}:{}",
                c.pick(&["compare", "reverse", "equal", "lt"]),
                x + c.int(-4, 4)
            )
        }
        "calendar" => {
            let offset = c.pick(&[-43200, -19800, 0, 3600, 19800, 20700, 50400]);
            let stamp = c.extra(
                &[0, 951782400, 2147483647, -1],
                c.int(-2000000000, 2300000000),
            );
            format!("{}:{stamp}:{offset}", c.pick(&["offset", "utc", "seconds"]))
        }
        "stream_offset" => {
            let data = wire(&c.list(&["a", "é", "\0", "日", "🙂", "\n"], 8).concat());
            let op = c.pick(&["read", "seek", "bytes"]);
            let pos = c.int(0, 18);
            let count = if op == "bytes" { 0 } else { c.int(0, 8) };
            format!("{op}:{data}:{pos}:{count}")
        }
        _ => unreachable!(),
    }
}
