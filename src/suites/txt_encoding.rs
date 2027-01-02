use super::Case;

pub const FAMILIES: &[&str] = &[
    "encoding_pair",
    "encoding_alias",
    "encoding_copy",
    "encoding_retag",
    "encoding_new",
    "encoding_bytes",
    "encoding_ord",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let value = || {
        c.pick(&[
            "u", "a", "b", "u61", "uc3a9", "uff", "a61", "aff", "bff", "b41", "u00",
        ])
    };
    let enc = || c.pick(&["UTF-8", "US-ASCII", "ASCII-8BIT"]);
    match family {
        "encoding_pair" => format!("{}:{}", value(), value()),
        "encoding_alias" => c
            .pick(&[
                "UTF-8",
                "utf-8",
                "ASCII",
                "ASCII-8BIT",
                "binary",
                "US-ASCII",
                "UTF-16LE",
                "invalid-encoding",
            ])
            .to_owned(),
        "encoding_copy" => format!(
            "{}:{}:{}",
            c.pick(&["copy", "inplace", "replace"]),
            value(),
            enc()
        ),
        "encoding_retag" => format!("{}:{}:{}", enc(), value(), enc()),
        "encoding_new" => format!("{}:{}", enc(), value()),
        "encoding_bytes" => format!("{}:{}:{}", c.int(-4, 4), value(), c.int(0, 4)),
        "encoding_ord" => value().to_owned(),
        _ => unreachable!(),
    }
}
