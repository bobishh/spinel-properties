use super::{Case, binary, latin1, wire};
pub const FAMILIES: &[&str] = &[
    "slice_literal",
    "sub_encoding",
    "join_numeric",
    "join_coercion",
];

const MODES: &[&str] = &["ascii", "utf8", "bin"];
const REPLACEMENTS: &[&str] = &[
    "u",
    "u78",
    "u00",
    "uc3a9",
    "uf09f9982",
    "b",
    "b61",
    "bff",
    "b00ff",
];
const SEPARATORS: &[&str] = &["u", "u2c", "uc3a9", "u00", "b78", "bff", "b00ff"];

fn subject(c: &Case, mode: &str) -> String {
    let mut alphabet = vec!["a", "x", "b", "\0", "\n"];
    match mode {
        "utf8" => alphabet.extend(["é", "🙂"]),
        "bin" => alphabet.extend(["ÿ", "\u{80}"]),
        _ => {}
    }
    let a = c.list(&alphabet, 10).concat();
    let b = c.list(&alphabet, 8).concat();
    let text = c.pick(&["", "x", "a\0x", "xx", &a, &b]);
    if mode == "bin" {
        binary(&latin1(text))
    } else {
        wire(text)
    }
}

pub(super) fn generate(c: &Case, f: &str) -> String {
    match f {
        "slice_literal" => {
            let mode = c.pick(MODES);
            if c.pick(&[false, false, true]) {
                return c
                    .pick(&[
                        "utf8:uc3a9:ba9",
                        "utf8:uc3a9:bc3",
                        "bin:bff:uc3a9",
                        "bin:bc3a9:uc3a9",
                    ])
                    .into();
            }
            let s = subject(c, mode);
            let other = subject(c, c.pick(MODES));
            let needle = c.pick(&["u", "u78", "u00", "u0078", "uc3a9", &s, &other]);
            format!("{mode}:{s}:{needle}")
        }
        "sub_encoding" => {
            let mode = c.pick(MODES);
            let op = c.pick(&["sub", "gsub", "indexed", "stored"]);
            let pattern = c.pick(&["match", "empty", "lookahead"]);
            format!(
                "{op}:{pattern}:{mode}:{}:{}",
                subject(c, mode),
                c.pick(REPLACEMENTS)
            )
        }
        "join_numeric" => {
            let kind = c.pick(&["int", "float", "boxed_int", "boxed_float"]);
            let values = c.numbers(-10000, 10000, 9);
            format!("{kind}:{}:{values}", c.pick(SEPARATORS))
        }
        "join_coercion" => {
            let op = c.pick(&["str", "ary", "fallback", "bad_str", "bad_ary", "second"]);
            let random = subject(c, c.pick(MODES));
            let value = c.extra(REPLACEMENTS, &random);
            format!(
                "{op}:{value}:{}:{}",
                c.pick(SEPARATORS),
                c.pick(&["single", "leading", "trailing"])
            )
        }
        _ => unreachable!(),
    }
}
