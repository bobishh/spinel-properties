use super::{Case, binary, wire};
pub const FAMILIES: &[&str] = &[
    "str_pad_lines",
    "range_ops",
    "enum_ops",
    "str_scrub_conv",
    "scrub_boxed",
];
fn subject(c: &Case) -> String {
    let tokens = &[
        "a", "z", "9", "\0", "\n", "\r\n", "::", "é", "α", "🙂", "\u{301}",
    ];
    match c.pick(&["ascii", "utf8", "binary"]) {
        "ascii" => wire(&c.text(
            &[
                "",
                "a",
                "z",
                "Z9",
                "99",
                "azz",
                "a\0b",
                "a\r\nb\n",
                "\n\na\n\n\nb\n",
                "a::b::",
            ],
            &tokens[..7],
            7,
        )),
        "utf8" => wire(&c.text(
            &[
                "é",
                "é🙂",
                "🙂\nβ\r\n",
                "e\u{301}",
                "α::β::",
                "Ａ９",
                "é\0é",
                "Ω",
                "ß",
            ],
            tokens,
            7,
        )),
        _ => c
            .extra(
                &[
                    "b",
                    "b00",
                    "bff",
                    "bfeff",
                    "b6100ff",
                    "bc3a90aff",
                    "b610d0a",
                ],
                &binary(&c.list(
                    &[0, 10, 13, 58, 65, 97, 122, 127, 128, 195, 233, 254, 255],
                    7,
                )),
            )
            .into(),
    }
}
fn pad_lines(c: &Case) -> String {
    let op = c.pick(&[
        "ljust",
        "rjust",
        "center",
        "lines",
        "each_line",
        "reverse",
        "succ",
        "next",
    ]);
    let s = subject(c);
    match op {
        "ljust" | "rjust" | "center" => format!(
            "{op}:{s}:{}:{}",
            c.int(-2, 12),
            c.pick(&[
                "default",
                c.pick(&[
                    "u",
                    "u20",
                    "u2e",
                    "u6162",
                    "uc3a9",
                    "uc3a9f09f9982",
                    "u0078",
                    "b",
                    "b2e",
                    "bff61"
                ])
            ])
        ),
        "lines" | "each_line" => format!(
            "{op}:{s}:{}:{}",
            c.pick(&[
                "n",
                "u",
                "u0a",
                "u0d0a",
                "u3a3a",
                "u00",
                "uc3a9",
                "uf09f9982",
                "b0a",
                "bff"
            ]),
            c.pick(&["true", "false"])
        ),
        _ => format!("{op}:{s}"),
    }
}
fn range(c: &Case) -> String {
    let op = c.pick(&[
        "to_a", "size", "count", "include?", "cover?", "step", "first", "last", "minmax", "bsearch",
    ]);
    let options: &[&[&str]] = &[
        &[],
        &["", "a", "b", "c", "d"],
        &["08", "09", "10", "11", "12"],
        &["x", "y", "z", "aa", "ab"],
        &["α", "β", "γ", "δ"],
        &["é", "ê", "ë"],
    ];
    let pool = c.pick(options);
    let endpoint = || {
        if pool.is_empty() {
            format!("i{}", c.int(-6, 6))
        } else {
            wire(c.pick(pool))
        }
    };
    let first = endpoint();
    let last = c.pick(&[first.clone(), endpoint(), endpoint()]);
    let prefix = format!(
        "{op}:{first}:{last}:{}",
        c.pick(&["inclusive", "exclusive"])
    );
    let target = || c.pick(&[first.clone(), last.clone(), endpoint()]);
    match op {
        "include?" | "cover?" => format!("{prefix}:{}", target()),
        "step" => format!("{prefix}:{}", c.int(1, 4)),
        "first" | "last" => format!(
            "{prefix}:{}",
            c.pick(&["default".into(), c.int(-1, 6).to_string()])
        ),
        "bsearch" => format!("{prefix}:{}:{}", target(), c.pick(&["exact", "predicate"])),
        _ => prefix,
    }
}
fn enumerable(c: &Case) -> String {
    let op = c.pick(&[
        "tally",
        "group_by",
        "chunk",
        "slice_when",
        "slice_before",
        "each_cons",
        "each_slice",
        "minmax",
        "minmax_by",
        "flat_map",
        "filter_map",
        "take_while",
        "drop_while",
    ]);
    let all = &[
        "i-3",
        "i-2",
        "i-1",
        "i0",
        "i1",
        "i2",
        "i3",
        "u",
        "u61",
        "u62",
        "u6161",
        "uc3a9",
        "uf09f9982",
        "n",
    ];
    let xs = c
        .list(
            c.pick(&[&all[..7], &all[7..13], all, &["i0", "i1", "n"]]),
            7,
        )
        .join(",");
    if matches!(op, "each_cons" | "each_slice") {
        format!("{op}:{xs}:{}", c.int(-1, 5))
    } else {
        format!("{op}:{xs}")
    }
}
fn scrub(c: &Case, boxed: bool) -> String {
    let op = if boxed {
        c.pick(&["block", "nil", "both"])
    } else {
        c.pick(&[
            "scrub_default",
            "scrub_replacement",
            "scrub_block",
            "valid_encoding?",
            "chars",
            "codepoints",
        ])
    };
    let fragments = &[
        "",
        "80",
        "bf",
        "c0",
        "c0af",
        "fe",
        "ff",
        "c2",
        "e2",
        "e282",
        "f0",
        "f09f",
        "f09f99",
        "eda080",
        "f4908080",
        "6180c3a9fe62",
        "e28241",
        "c3a9",
        "f09f9982",
        "610062",
    ];
    let joined = c.list(fragments, 4).concat();
    let random = hex::encode(c.list(&[0, 65, 128, 191, 192, 195, 226, 240, 254, 255], 7));
    let mut choices = fragments.to_vec();
    choices.extend([joined.as_str(), random.as_str()]);
    let text = c.pick(&choices);
    if boxed || op == "scrub_replacement" {
        format!(
            "{op}:{}{text}:{}",
            if boxed { c.pick(&["u", "u", "b"]) } else { "u" },
            c.pick(&[
                "u",
                "u3f",
                "uc3a9",
                "uf09f9982",
                "u00",
                "u80",
                "b3f",
                "bff",
                "bc3a9"
            ])
        )
    } else {
        format!("{op}:u{text}")
    }
}
pub(super) fn generate(c: &Case, f: &str) -> String {
    match f {
        "str_pad_lines" => pad_lines(c),
        "range_ops" => range(c),
        "enum_ops" => enumerable(c),
        "str_scrub_conv" | "scrub_boxed" => scrub(c, f == "scrub_boxed"),
        _ => unreachable!(),
    }
}
