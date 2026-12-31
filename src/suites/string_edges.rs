use super::{Case, binary, wire};

pub const FAMILIES: &[&str] = &[
    "first_join",
    "escape_label",
    "sub_tail",
    "complement",
    "append_guard",
    "scrub_argument",
    "copy_scan",
];

fn sample(c: &Case) -> String {
    let bytes = c.list(&[0, b'a', b'x', b'.', b'\n', b' ', 128, 255], 8);
    let text = c
        .list(&["a", "x", "é", "Ā", "🙂", "\0", "\n", "?", "."], 8)
        .concat();
    if c.coin() {
        wire(&text)
    } else if c.coin() {
        binary(&bytes)
    } else {
        c.pick(&["u", "b", "uc3a9", "bff"]).to_owned()
    }
}

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "first_join" => {
            let op = c.pick(&["flat", "nested", "nil", "numeric", "ascii", "ascii_tail"]);
            format!("{op}:{}:{}:{}", sample(c), sample(c), sample(c))
        }
        "escape_label" => {
            let op = c.pick(&["escape", "quote", "ascii"]);
            let text = c
                .list(
                    &[
                        "a", "b", "é", "\0", " ", "\t", "\n", "?", "-", "[", "]", "#", "\\", "*",
                        "^", "$", ".",
                    ],
                    16,
                )
                .concat();
            let subject = if c.coin() {
                wire(&text)
            } else {
                binary(text.as_bytes())
            };
            format!("{op}:{subject}")
        }
        "sub_tail" => {
            let op = c.pick(&["sub", "gsub", "lookahead", "stored"]);
            let prefix = c.list(&["a", "x", "\0", "é"], 4).concat();
            let suffix = c.list(&["x", "b", "\n", "é", "🙂"], 5).concat();
            let text = format!("{prefix}x{suffix}");
            let subject = if c.coin() {
                let mut s = text.into_bytes();
                if c.coin() {
                    s.push(255)
                }
                binary(&s)
            } else {
                wire(&text)
            };
            format!("{op}:{subject}:{}", sample(c))
        }
        "complement" => {
            let op = c.pick(&["tr", "tr_s", "tr!", "tr_s!"]);
            let text = c
                .list(&["a", "a", "b", "x", "é", "Ā", "🙂", "\0"], 12)
                .concat();
            let from = c.pick(&["^a", "^é", "^Ā", "^a-z", "^🙂", "^aĀ", "^é-ê", "^\0", "a-z"]);
            let to = c.pick(&["", "x", "é", "éê", "Ā", "🙂", "a-c", "\0"]);
            format!("{op}:{}:{}:{}", wire(&text), wire(from), wire(to))
        }
        "append_guard" => {
            let op = c.pick(&["append", "concat", "boxed", "mutable"]);
            format!("{op}:{}:{}", sample(c), sample(c))
        }
        "scrub_argument" | "copy_scan" => {
            let op = if family == "copy_scan" {
                c.pick(&["clone", "checked", "dup", "miss", "binary_miss"])
            } else {
                c.pick(&["known", "unknown", "bang", "bad", "raise"])
            };
            let bytes = c.list(&[0, b'a', b'x', 128, 195, 169, 255], 9);
            let subject = if c.coin() {
                format!("u{}", hex::encode(bytes))
            } else if c.coin() {
                sample(c)
            } else {
                wire(c.pick(&["🙂", "é", "a"]))
            };
            let repl = if c.coin() {
                sample(c)
            } else {
                c.pick(&["bc3a9", "u80", "bff", "u3f"]).to_owned()
            };
            format!("{op}:{subject}:{repl}")
        }
        _ => unreachable!(),
    }
}
