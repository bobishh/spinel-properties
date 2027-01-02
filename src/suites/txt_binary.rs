use super::{Case, binary, wire};

pub const FAMILIES: &[&str] = &[
    "unpack_offset",
    "unpack_yield",
    "pack_cursor",
    "pack_bits",
    "pack_integer",
    "pack_ber",
    "unpack_utf",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let bytes = || binary(&c.list(&[0u8, 1, 2, 7, 32, 65, 127, 128, 192, 255], 12));
    match family {
        "unpack_offset" => format!(
            "{}:{}:{}",
            c.pick(&["c", "C", "n", "s<", "l>", "Q<"]),
            bytes(),
            c.int(-2, 13)
        ),
        "unpack_yield" => format!(
            "{}:{}",
            c.pick(&["C*", "n*", "C2n", "xC*", "a2C*"]),
            bytes()
        ),
        "pack_cursor" => format!(
            "{}:{}:{}",
            c.pick(&["@1C", "X1C", "x2C", "@0C", "@5C", "X3C"]),
            bytes(),
            c.int(0, 255)
        ),
        "pack_bits" => {
            let fmt = c.pick(&["B", "b", "H", "h"]);
            let digits = if fmt == "H" || fmt == "h" {
                c.list(&["a", "f", "0", "1", "5"], 12)
            } else {
                c.list(&["0", "1"], 12)
            };
            format!("{fmt}:{}:{}", digits.concat(), c.int(0, 15))
        }
        "pack_integer" => format!(
            "{}:{}:{}",
            c.pick(&["s<", "S>", "l<", "L>", "q>", "Q<"]),
            c.pick(&[
                -4294967296i64,
                -65536,
                -32768,
                -1,
                0,
                32767,
                65535,
                4294967295
            ]),
            c.int(-100, 100)
        ),
        "pack_ber" => format!(
            "{}:{}",
            c.pick(&[0i64, 1, 127, 128, 129, 16383, 16384, 2147483648]),
            c.int(0, 100000)
        ),
        "unpack_utf" => format!(
            "{}:{}",
            c.pick(&["bff", "bc080", "bc3", "bf4908080", "bedb080", "bc3a9", "b"]),
            wire(&c.list(&["a", "é", "\0", "🙂"], 4).concat())
        ),
        _ => unreachable!(),
    }
}
