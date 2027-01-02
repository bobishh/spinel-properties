use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "packed_scrub",
    "packed_join",
    "packed_strip",
    "packed_match",
    "frozen_tags",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    if family == "frozen_tags" {
        let tag = || {
            c.pick(&[
                "aff", "a61", "ac3a9", "uc3a9", "u", "uff", "bff", "b78", "u61",
            ])
        };
        return format!("{}:{}", tag(), tag());
    }
    let mut base = c.pick(&["é", "a", "Ā", "🙂", " \t", ""]).to_owned();
    base.push_str(&c.list(&["a", "é", " ", "\0", "x", "中"], 8).concat());
    let payload = c.list(&["x", "y", "!", "\0", "é"], 9).concat();
    format!(
        "{}:{}:{}",
        wire(&base),
        wire(&payload),
        c.pick(&["m", "m0", "M"])
    )
}
