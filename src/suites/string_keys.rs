use super::{Case, binary, wire};

pub const FAMILIES: &[&str] = &["packed_key", "mutable_tags", "ascii_codepoint"];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "packed_key" => {
            let op = c.pick(&["binary", "utf8", "dup", "edited"]);
            let prefix = c.pick(&["uc3a9", "uf09f9982", "u61", "bff", "b00ff", "u"]);
            let data = c.list(&[0u8, 9, 10, 32, 65, 120, 128, 255], 9);
            let fmt = c.pick(&["m", "m0", "u", "M"]);
            format!("{op}:{prefix}:{}:{fmt}", binary(&data))
        }
        "mutable_tags" => {
            let op = c.pick(&["append", "concat", "multi", "plus"]);
            let tag = || c.pick(&["aff", "ac3a9", "a61", "a", "u61", "uc3a9", "uff", "bff"]);
            format!("{op}:{}:{}", tag(), tag())
        }
        "ascii_codepoint" => {
            let op = c.pick(&["append", "concat", "checked_append", "checked_concat"]);
            let prefix = wire(&c.list(&["0", "9", "1", "\0", "a", " "], 7).concat());
            let n = c.extra(
                &[-1, 0, 127, 128, 233, 255, 256, 0xd800, 0x110000],
                c.int(1, 512),
            );
            format!("{op}:{prefix}:{n}")
        }
        _ => unreachable!(),
    }
}
