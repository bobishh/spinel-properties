use super::{Case, binary, wire};

pub const FAMILIES: &[&str] = &[
    "escape_pipeline",
    "escaped_scan",
    "scrub_origin",
    "scrub_ascii",
    "pack_target",
    "mixed_bound",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let bytes = || c.list(&[0u8, 9, 36, 46, 65, 97, 127, 128, 195, 169, 255], 10);
    let text = || c.list(&["a", "é", "🙂", ".", "x", "\0", " "], 8).concat();
    match family {
        "escape_pipeline" => {
            let op = c.pick(&["escape", "quote"]);
            let input = c.list(&["a", "x", "b", ".", "\0", "?"], 9).concat();
            let from = c.pick(&["a", "b", "x", "0-9", "."]);
            let to = c.pick(&["é", "ç", "🙂", "A", "あ"]);
            format!("{op}:{}:{}:{}", wire(&input), wire(from), wire(to))
        }
        "escaped_scan" => {
            let input = if c.coin() {
                wire(&text())
            } else {
                format!("u{}", hex::encode(bytes()))
            };
            format!(
                "{}:{input}:{}",
                c.pick(&["escape", "quote", "unchecked"]),
                c.pick(&["u80", "uff", "u3f", "uc3a9"])
            )
        }
        "scrub_origin" => {
            let op = c.pick(&["join", "setbyte", "checked_setbyte", "copy", "checked"]);
            let input = if op == "join" {
                binary(&bytes())
            } else {
                wire(&format!("a{}", text()))
            };
            // The Integer is always an invalid replacement. Its value only
            // changes the input when setbyte writes it before scrub.
            let byte = if op.ends_with("setbyte") {
                c.int(0, 255)
            } else {
                1
            };
            format!("{op}:{input}:{byte}")
        }
        "scrub_ascii" => format!(
            "{}:{}",
            c.pick(&["default", "block", "explicit"]),
            binary(&bytes())
        ),
        "pack_target" => format!(
            "{}:{}:{}",
            c.pick(&["m0", "m", "M", "u"]),
            binary(&bytes()),
            c.pick(&["b", "u", "b61", "u61", "uc3a9"])
        ),
        "mixed_bound" => {
            let bound = c.pick(&[1i64 << 53, 1 << 52, 1 << 54, 1 << 31]) + c.int(-12, 12);
            format!(
                "{}:{}:{bound}",
                c.pick(&["upper", "lower"]),
                bound + c.int(-8, 8)
            )
        }
        _ => unreachable!(),
    }
}
