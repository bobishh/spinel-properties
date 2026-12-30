use super::{Case, csv, latin1};
pub const FAMILIES: &[&str] = &[
    "captures",
    "literal",
    "unicode",
    "generated",
    "clusters",
    "binary",
    "anchors",
    "classes",
    "repeat",
    "str_split",
    "str_part",
    "str_charset",
    "str_trim",
    "sub_backref",
    "pack_unpack",
    "re_advanced",
];
const MIXED: &[&str] = &[
    "a", "b", "x", " ", "0", "_", "\r", "\n", "\0", "ß", "é", "п", "👩", "中", "\u{301}",
    "\u{200d}", "🙂",
];
const SPACE: &[&str] = &[" ", "\t", "\x0b", "\x0c", "\r", "\n", "\r\n", "\0"];
const BASIC: &[&str] = &["a", "b", "\0", "é", "👩", "\n"];

fn pattern(c: &Case) -> String {
    let mut s = String::new();
    for _ in 0..c.int(1, 3) {
        let atom = c.pick(&[
            "a", "b", ".", "[^a]", r"\d", r"\s", r"\w", r"\x00", "[a-z]", "é", "(?=a)", "(?!b)",
            "(?:ab|a)",
        ]);
        s += atom;
        if !matches!(atom, "(?=a)" | "(?!b)") {
            s += c.pick(&["", "?", "+", "*", "*?", "{1,2}"])
        }
    }
    s
}

fn subject(c: &Case, tokens: &[&str], examples: &[&str], bin: bool) -> String {
    if c.coin() {
        return c.pick(examples).into();
    }
    let mut pool = tokens.to_vec();
    if bin {
        pool.extend(["ÿ", "\u{80}"])
    }
    c.list(&pool, 12).concat()
}

fn pack(c: &Case) -> (&'static str, String, bool, &'static str) {
    let fmt = c.pick(&[
        "H*", "h*", "m", "m0", "C*", "c*", "S<", "S>", "L<", "L>", "a*", "A*", "Z*", "U*",
    ]);
    match fmt {
        "U*" => (
            fmt,
            csv(&c.list(&[0, 65, 127, 128, 233, 2047, 2048, 0x1f469, 0x10ffff], 12)),
            false,
            "numbers",
        ),
        "C*" | "c*" => (
            fmt,
            c.numbers(-0x80000000, 0xffffffff, 12),
            false,
            "numbers",
        ),
        "S<" | "S>" | "L<" | "L>" => (
            fmt,
            c.int(-0x80000000, 0xffffffff).to_string(),
            false,
            "numbers",
        ),
        "H*" | "h*" => (
            fmt,
            String::from_utf8(c.list(b"0123456789abcdefABCDEF", 12)).unwrap(),
            false,
            "string",
        ),
        _ => (
            fmt,
            subject(
                c,
                &[SPACE, &["a", "é"]].concat(),
                &["", "a\0b", "a\0 ", "a\r\n", "é"],
                true,
            ),
            true,
            "string",
        ),
    }
}

fn advanced(c: &Case) -> (&'static str, String, &'static str) {
    if c.coin() {
        let mut tokens = MIXED.to_vec();
        tokens.extend([
            ".", "[", "]", "(", ")", "{", "}", "?", "*", "+", "^", "$", "|", "\\", "#", "-", "\t",
            "\x0c", "\x0b",
        ]);
        return (
            "",
            subject(c, &tokens, &["", "\0", "é.*", "a b#c", "\x0b"], false),
            "escape",
        );
    }
    let sources: &[(&str, &[&str])] = &[
        (r"(a|b)\1", &["aa", "bb", "ab", "éaa"]),
        (r"(?<n>a|b)\k<n>", &["aa", "bb", "ab", "ébb"]),
        ("(?<=a)b", &["ab", "bb", "éab"]),
        ("(?<!a)b", &["ab", "bb", "éb"]),
        ("(?>a+)ab|b", &["aab", "aaab", "aaba"]),
        ("a++ab|b", &["aab", "aaab", "aaba"]),
        ("(?i-m:a.b)", &["Axb", "a\nb", "A\0B"]),
    ];
    let (p, examples) = c.pick(sources);
    (
        p,
        subject(c, &["a", "b", "é", "A", "B", "\n", "\0"], examples, false),
        "match",
    )
}

fn operation(c: &Case, f: &str) -> String {
    let mut bin = !matches!(f, "pack_unpack" | "re_advanced" | "sub_backref") && c.coin();
    let mut arg = "";
    let mut offset = 0;
    let mut kind = "";
    let (p, s, op) = match f {
        "str_split" => {
            let p = c.pick(&["", " ", "\0", "a\0", "b", "é"]);
            let s = subject(
                c,
                &[SPACE, &["a", "b", "é", "👩"]].concat(),
                &[
                    "",
                    "a\0b",
                    "a\0",
                    "\0\0",
                    " b ",
                    " a\t\r\n b ",
                    "bébé",
                    "éé",
                ],
                bin,
            );
            offset = c.pick(&[-1, 0, 1, 2, 3]);
            (p, s, "split")
        }
        "str_part" => {
            let p = if c.coin() {
                kind = "regexp";
                c.pick(&["", "a+", r"\x00", r"a\x00", "b|a", "(?=b)", "$", "a.b"])
            } else {
                c.pick(&["", " ", "\0", "a\0", "b", "é", "\0b", "ab"])
            };
            let s = subject(
                c,
                BASIC,
                &["", "ababa", "a\0b\0", "éabé", "éé", "aab", "bb"],
                bin,
            );
            let op = c.pick(&["partition", "rpartition", "index", "rindex"]);
            offset = c.int(-14, 14);
            (p, s, op)
        }
        "str_charset" => {
            let p = c.pick(&[
                "a-z", "^a", "\0", "\\", r"\-", "a-", "-a", r"a\-z", r"\^", "é", "é-ê", "^é", "",
            ]);
            let s = subject(
                c,
                &["a", "b", "z", "^", "\\", "-", "\0", "é", "ê", "👩"],
                &["", "aaabbb", "ééêê", "a-z\\^", "\0a\0", "\0\0"],
                bin,
            );
            let op = c.pick(&["tr", "tr_s", "delete", "count", "squeeze"]);
            arg = c.pick(&["x", "A-Z", "^", "\0", r"\-", "é", "éê", ""]);
            (p, s, op)
        }
        "str_trim" => {
            let p = c.pick(&[SPACE, &["", "é", "a\0", "b"]].concat());
            let s = subject(
                c,
                &[SPACE, &["a", "b", "é", "👩"]].concat(),
                &[
                    "",
                    "a\0",
                    "\0a\0",
                    "a\r\n\r\n",
                    "a\r",
                    "a\n",
                    " \té\r\n",
                    "é",
                    "éé",
                    "\0\0",
                ],
                bin,
            );
            (
                p,
                s,
                c.pick(&[
                    "chomp",
                    "chop",
                    "strip",
                    "lstrip",
                    "rstrip",
                    "delete_prefix",
                    "delete_suffix",
                    "start_with?",
                    "end_with?",
                    "include?",
                ]),
            )
        }
        "sub_backref" => {
            let p = c.pick(&[
                "(a)?(b)", "(a)|(b)", "(a*)", "(a(b)?)", "(a)(b)?", "(.)", "()",
            ]);
            let s = subject(c, BASIC, &["", "a", "b", "aba", "éa\0b👩", "éabé"], false);
            let op = c.pick(&[
                "sub",
                "gsub",
                "sub_hash",
                "gsub_hash",
                "begin",
                "end",
                "pre_match",
                "post_match",
                "captures",
                "values_at",
            ]);
            arg = c.pick(&[
                r"\0", r"\1", r"\&", r"\'", "\\\x60", r"\+", r"\\", r"<\1|\+>", "é\0\\&",
            ]);
            offset = c.int(0, 2);
            (p, s, op)
        }
        "pack_unpack" => {
            let (p, s, b, op) = pack(c);
            bin = b;
            (p, s, op)
        }
        "re_advanced" => advanced(c),
        _ => unreachable!(),
    };
    let encode = |s: &str| {
        if bin {
            hex::encode(latin1(s))
        } else {
            hex::encode(s)
        }
    };
    let pat = if kind == "regexp" {
        hex::encode(p)
    } else {
        encode(p)
    };
    let mode = if bin { "bin" } else { "utf8" };
    format!(
        "{pat}:{}:{mode}:{op}:{}:{offset}:{kind}",
        encode(&s),
        encode(arg)
    )
}
pub(super) fn generate(c: &Case, f: &str) -> String {
    let mut tokens = MIXED;
    let p = match f {
        "captures" => c.pick(&[
            "(a)?(b)",
            "(a)|(b)",
            "((a)?b)*",
            r"(\w)(\d)?",
            "(.*?)(a)",
            "(?=(.))",
            "(a*)(b*)",
            "(a)?()",
            "(?<a>a)(?<b>b)?",
        ]),
        "literal" => {
            tokens = &["a", "b", "x", "\0", "é", "👩"];
            c.pick(&["x", "b", "ab", "é", ""])
        }
        "unicode" => {
            tokens = &[
                "s", "ß", "ſ", "ẞ", "ﬀ", "f", "i", "ﬃ", "ı", "İ", "K", "K", "Σ", "σ", "ς",
            ];
            c.pick(&[
                "(?i:ss)", "(?i:ß)", "(?i:Σ)", "(?i:k)", "(?i:σ)", "(?i:s)", "(?i:İ)", "(?i:ﬀ)",
                "(?i:ffi)", "(?i:i)",
            ])
        }
        "generated" => &pattern(c),
        "clusters" => {
            tokens = &[
                "x",
                "\r",
                "\n",
                "\t",
                "\u{85}",
                "\u{200b}",
                "\u{2028}",
                "👨",
                "👩",
                "🏿",
                "🏻",
                "\u{200d}",
                "\u{fe0f}",
                "\u{301}",
                "🇩",
                "🇪",
                "🚀",
                "🧑🏽‍🚀",
            ];
            r"\X"
        }
        "binary" => {
            let p = c.pick(&["X", "(?=X)", "^", "$", ".", "X*", r"\x00"]);
            return format!(
                "{}:{}",
                hex::encode(p),
                hex::encode(c.list(&[0, 1, 88, 255, 254, 127, 64, 13, 10, 195, 169], 12))
            );
        }
        "anchors" => c.pick(&[
            "^", "$", r"\A", r"\Z", r"\z", r"\b", r"\B", "(?=a)", "(?<=a)", "(?=.)", r"(?=\n)",
            r"(?=\z)",
        ]),
        "classes" => c.pick(&[
            r"\d+",
            r"\w+",
            r"\s+",
            "[[:alpha:]]+",
            "[[:word:]]+",
            r"\p{L}+",
            r"\R",
            "[^a]+",
            "[[:ascii:]]+",
            "[a-z&&[^b]]+",
        ]),
        "repeat" => c.pick(&[
            "a*", "a*?", "a?", "a|b", "a|", "|a", ".{0,2}", "(?:ab)?", "[^a]*", r"\s*", "(?:a|b)+",
            "(?i:ss)", r"a\Kb",
        ]),
        _ => return operation(c, f),
    };
    format!(
        "{}:{}",
        hex::encode(p),
        hex::encode(c.list(tokens, 12).concat())
    )
}
