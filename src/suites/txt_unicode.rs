use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "cluster_walk",
    "codepoint_walk",
    "fold_compare",
    "case_options",
    "normal_form",
    "line_chunks",
    "dump_restore",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let glyphs = || {
        wire(
            &c.list(
                &[
                    "a",
                    "A",
                    "İ",
                    "Σ",
                    "é",
                    "ß",
                    "e\u{301}",
                    "ﬁ",
                    "\0",
                    "中",
                    "\r\n",
                    "👩‍🔬",
                    "🇬🇧",
                ],
                8,
            )
            .concat(),
        )
    };
    match family {
        "cluster_walk" => format!("{}:{}", c.pick(&["direct", "enum"]), glyphs()),
        "codepoint_walk" => format!(
            "{}:{}",
            c.pick(&["bff", "u", "uff", "uc3", "uc3a9"]),
            glyphs()
        ),
        "fold_compare" => format!(
            "{}:{}:{}",
            c.pick(&["same", "lower", "other", "binary"]),
            glyphs(),
            glyphs()
        ),
        "case_options" => format!(
            "{}:{}",
            c.pick(&["fold", "turkic", "swap", "capitalize", "ascii"]),
            glyphs()
        ),
        "normal_form" => format!("{}:{}", c.pick(&["nfc", "nfd", "nfkc", "nfkd"]), glyphs()),
        "line_chunks" => format!(
            "{}:{}:{}",
            c.pick(&["nil", "empty", "lf", "word"]),
            wire(&c.list(&["a", "é", "\n", "\r\n", "\n\n", "\0"], 10).concat()),
            c.pick(&["keep", "chomp"])
        ),
        "dump_restore" => format!(
            "{}:{}",
            c.pick(&["uc3", "u00", "bff", "u237b", "u225c", "u"]),
            glyphs()
        ),
        _ => unreachable!(),
    }
}
