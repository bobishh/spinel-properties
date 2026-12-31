use super::Case;

pub const FAMILIES: &[&str] = &[
    "nullable_call",
    "radix",
    "compare_limit",
    "hex_float",
    "range_member",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "nullable_call" => {
            let op = c.pick(&["clamp", "safe", "float", "mask", "raise", "write"]);
            let receiver = c.pick(&["nil", "number"]);
            let lo = c.int(-32, 32);
            format!(
                "{op}:{receiver}:{}:{lo}:{}",
                c.int(-120, 120),
                lo + c.int(-1, 24)
            )
        }
        "radix" => {
            let op = c.pick(&["direct", "boxed", "nil", "two", "bad"]);
            let base = c.extra(&[-1, 0, 1, 2, 8, 16, 36, 37], c.int(2, 36));
            let base = if op == "bad" { 0 } else { base };
            format!(
                "{op}:{}:{base}",
                if op == "nil" {
                    0
                } else {
                    c.int(-100000, 100000)
                }
            )
        }
        "compare_limit" => {
            let op = c.pick(&["lt", "le", "gt", "ge", "upto", "downto", "nullable"]);
            format!(
                "{op}:{}:{}:{}",
                c.int(-32, 32),
                c.int(-32, 32),
                c.pick(&[0, 1, -1, 2])
            )
        }
        "hex_float" => {
            let (op, sign) = c.pick(&[("plus", "+"), ("minus", "-"), ("unsigned", "")]);
            let prefix = c.pick(&["0x", "0X"]);
            let digits = c
                .list(&["0", "1", "2", "7", "8", "9", "a", "F", "_"], 15)
                .concat();
            let fraction = c.pick(&["", ".", ".f", ".0_8", "._", ".8"]);
            let exponent = c.pick(&["", "p", "P+", "p-", "p+", "P"]);
            let tail = c.pick(&["", " ", "g", "_", "__1", "\0ff"]);
            let padding = c.pick(&["", " ", "\t", "\n "]);
            let n = if c.coin() {
                c.int(0, 150).to_string()
            } else {
                String::new()
            };
            let text = format!("{padding}{sign}{prefix}{digits}{fraction}{exponent}{n}{tail}");
            format!("{op}:{}", hex::encode(text))
        }
        "range_member" => {
            let op = c.pick(&["inclusive", "exclusive"]);
            let a = c.int(0, 127);
            let b = c.int(0, 127);
            let value = c.extra(&[a, b, b], c.int(0, 127));
            format!("{op}:{a:02x}:{b:02x}:{value:02x}")
        }
        _ => unreachable!(),
    }
}
