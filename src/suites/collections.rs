use super::{Case, binary, wire};

pub const FAMILIES: &[&str] = &[
    "str_slice",
    "str_case",
    "str_format",
    "format_encoding",
    "join_encoding",
    "arr_ops",
    "num_ops",
    "hash_ops",
];
const FLOATS: &[&str] = &[
    "-155.5",
    "-125.0",
    "-2.675",
    "-1.5",
    "-0.5",
    "-0.01",
    "-0.0",
    "0.0",
    "0.01",
    "0.5",
    "1.5",
    "2.675",
    "125.0",
    "155.5",
    "1234567.875",
];
const BINARY: &[&str] = &["b", "b4162", "b0061", "b610062", "bc3a90041", "be9ff61"];
const ATOMS: &[&str] = &[
    "n", "i-2", "i-1", "i0", "i1", "i2", "u", "u61", "uc3a9", "u610062",
];
const KEYS: &[&str] = &[
    "n", "i-1", "i0", "i1", "u", "u61", "uc3a9", "u610062", "sa", "sz",
];
fn number(c: &Case) -> i64 {
    c.extra(
        &[
            -151,
            -150,
            -149,
            -15,
            -1,
            0,
            1,
            15,
            149,
            150,
            151,
            -1152921504606846976,
            -9007199254740993,
            9007199254740993,
            1152921504606846976,
        ],
        c.int(-1000000, 1000000),
    )
}
fn subject(c: &Case) -> String {
    let chars = &[
        "a", "A", "z", " ", "\0", "ß", "é", "İ", "Σ", "σ", "ς", "п", "🙂",
    ];
    match c.pick(&["ascii", "utf8", "binary"]) {
        "ascii" => wire(&c.text(&["", "a", "AbC", "\0", "a\0B"], &chars[..5], 7)),
        "utf8" => wire(&c.text(&["é", "é\0a🙂é", "ß", "Σσς", "İ", "п", "ßéİΣσςп"], chars, 7)),
        _ => c
            .extra(
                BINARY,
                &binary(&c.list(&[0, 1, 10, 32, 65, 97, 127, 128, 195, 233, 255], 7)),
            )
            .into(),
    }
}
fn bounds(c: &Case, size: i64) -> String {
    let span = [
        -size - 1,
        -size,
        -1,
        0,
        1,
        size - 1,
        size,
        size + 1,
        c.int(-15, 15),
    ];
    let shape = c.pick(&[
        "index",
        "length",
        "inclusive",
        "exclusive",
        "endless",
        "beginless",
        "beginless_exclusive",
        "endless_exclusive",
    ]);
    format!("{shape}:{}:{}", c.pick(&span), c.pick(&span))
}
fn slice(c: &Case) -> String {
    let op = c.pick(&["slice", "slice!", "byteslice", "byteindex", "byterindex"]);
    let s = subject(c);
    let bytes = hex::decode(&s[1..]).unwrap();
    let bin = s.starts_with('b');
    let n = bytes.len() as i64;
    let size = if bin || op == "byteslice" {
        n
    } else {
        std::str::from_utf8(&bytes).unwrap().chars().count() as i64
    };
    let range = bounds(c, size);
    if matches!(op, "byteindex" | "byterindex") {
        let pos = c.extra(&[-n - 1, -n, -1, 0, 1, 2, n, n + 1], c.int(-15, 15));
        let needle = if bin {
            c.pick(&["b", "b61", "b00", "b610062", &s, "bff"])
        } else {
            c.pick(&["u", "u61", "u00", "u610062", "uc3a9", "uf09f9982", &s])
        };
        format!("{op}:{s}:offset:{pos}:0:{needle}")
    } else {
        format!("{op}:{s}:{range}")
    }
}
fn array<T: AsRef<str>>(items: &[T]) -> String {
    let mut s = format!("a{}", items.len());
    for v in items {
        s.push(',');
        s += v.as_ref()
    }
    s
}
fn string_format(c: &Case) -> String {
    if c.pick(&[false, false, true]) {
        let fmt = c.pick(&[
            "%c", "%3c", "%.0s", "%.1s", "%c%s", "%.0s%s", "%.1s%s", "%s%c",
        ]);
        let pool = &[
            "u", "u00", "u61", "uc3a9", "u61c3a9", "bff", "b61", "b61ff", "i-1", "i233", "i256",
            "i1114112",
        ];
        let args = fmt[1..]
            .split('%')
            .map(|s| c.pick(if s.ends_with('c') { pool } else { &pool[..8] }))
            .collect::<Vec<_>>();
        return format!("%:{fmt}:{}:{}", array(&args), c.pick(&["bin", "utf8"]));
    }
    let op = c.pick(&["sprintf", "%"]);
    let fmt = c.pick(&[
        "%s", "%p", "%d", "%i", "%x", "%X", "%o", "%b", "%05d", "%-6s", "%.3s", "%+d", "% d", "%%",
    ]);
    let arg = c.pick(&[
        format!("i{}", number(c)),
        format!("f{}", c.pick(FLOATS)),
        wire(c.pick(&[
            "-15",
            "0",
            "042",
            "123456789012345",
            "2.5",
            "12a",
            "",
            "1_2",
            " 42 ",
        ])),
        subject(c),
    ]);
    format!("{op}:{fmt}:{arg}")
}
fn format_encoding(c: &Case) -> String {
    let op = c.pick(&["sprintf", "%"]);
    let mode = c.pick(&["ascii", "ascii", "utf8", "bin"]);
    let fmt = c.pick(&["%s", "%c", "%3c", "%.1s", "%p", "%d"]);
    let arg = match fmt {
        "%c" | "%3c" => format!(
            "i{}",
            c.extra(
                &[-1, 0, 65, 127, 128, 233, 255, 256, 0x10ffff, 0x110000],
                c.int(0, 512)
            )
        ),
        "%d" => format!("i{}", number(c)),
        _ => subject(c),
    };
    format!("{op}:{fmt}:{arg}:{mode}")
}
fn array_ops(c: &Case) -> String {
    let op = c.pick(&[
        "slice",
        "rotate",
        "flatten",
        "compact",
        "uniq",
        "zip",
        "bsearch_index",
        "join",
    ]);
    if op == "bsearch_index" {
        let mut nums = c.list(&[-3, -2, -1, 0, 1, 2, 3, 4], 7);
        nums.sort_unstable();
        return format!(
            "{op}:{}:{}:{}",
            array(&nums.iter().map(|n| format!("i{n}")).collect::<Vec<_>>()),
            c.int(-4, 5),
            c.pick(&["exact", "predicate"])
        );
    }
    let items = [
        ATOMS,
        BINARY,
        &["a0", "a1,n", "a2,i1,uc3a9", "a2,u610062,a2,i1,n", "a1,bff"],
    ]
    .concat();
    let xs = c.list(&items, 7);
    let prefix = format!("{op}:{}", array(&xs));
    match op {
        "slice" => format!("{prefix}:{}", bounds(c, xs.len() as i64)),
        "rotate" => format!("{prefix}:{}", c.int(-12, 12)),
        "flatten" => format!("{prefix}:{}", c.int(-2, 3)),
        "zip" => format!("{prefix}:{}", array(&c.list(&items, 7))),
        "join" => format!(
            "{prefix}:{}",
            c.pick(&[&["u", "u2c", "u00", "uc3a9"][..], BINARY].concat())
        ),
        _ => prefix,
    }
}
fn num_ops(c: &Case) -> String {
    let op = c.pick(&[
        "div",
        "modulo",
        "divmod",
        "remainder",
        "<<",
        ">>",
        "bit_length",
        "to_s",
        "round",
        "floor",
        "ceil",
        "truncate",
        "float_round",
        "float_floor",
        "float_ceil",
        "float_truncate",
        "to_i",
    ]);
    if op == "to_i" {
        let arg = c.pick(&[
            wire("0x10"),
            wire(" 1_2 "),
            wire("-0b101"),
            wire("0_0"),
            wire("12a"),
            wire(""),
            wire("+42"),
            wire("077"),
            wire("-0Xf"),
            wire("１２"),
            wire("1\0a"),
            binary(&[49, 50, 255]),
            wire(&c.int(-999, 999).to_string()),
        ]);
        return format!("{op}:{arg}:{}", c.pick(&[0, 2, 3, 8, 10, 16, 36]));
    }
    if op.starts_with("float_") {
        return format!("{op}:{}:{}", c.pick(FLOATS), c.int(-2, 2));
    }
    let n = number(c);
    let arg = match op {
        "div" | "modulo" | "divmod" | "remainder" => {
            c.pick(&[-101, -10, -3, -2, -1, 0, 1, 2, 3, 10, 101])
        }
        "<<" | ">>" => c.extra(
            &[-70, -64, -63, -32, -1, 0, 1, 32, 63, 64, 70],
            c.int(-20, 20),
        ),
        "to_s" => c.pick(&[2, 3, 8, 10, 16, 36]),
        _ => c.int(-2, 2),
    };
    format!("{op}:{n}:{arg}")
}

// Preserve insertion order when replacing a value.
#[derive(Default)]
struct Hash(Vec<(&'static str, String)>);
impl Hash {
    fn insert(&mut self, key: &'static str, v: String) {
        if let Some(pair) = self.0.iter_mut().find(|p| p.0 == key) {
            pair.1 = v
        } else {
            self.0.push((key, v))
        }
    }
    fn wire(&self) -> String {
        let mut s = format!("h{}", self.0.len());
        for (k, v) in &self.0 {
            s += &format!(",{k},{v}")
        }
        s
    }
}
fn hash_ops(c: &Case) -> String {
    let op = c.pick(&[
        "merge",
        "slice",
        "except",
        "transform_keys",
        "transform_values",
        "invert",
        "fetch_values",
        "dig",
    ]);
    let keys = [KEYS, BINARY].concat();
    let atoms = [ATOMS, BINARY].concat();
    let hash = || {
        let mut h = Hash::default();
        for k in c.list(&keys, 5) {
            h.insert(k, c.pick(&atoms).into())
        }
        h
    };
    let mut h = hash();
    let mut pool = h.0.iter().map(|p| p.0).collect::<Vec<_>>();
    pool.extend(&keys);
    let key = || c.pick(&pool);
    match op {
        "merge" => format!("{op}:{}:{}", h.wire(), hash().wire()),
        "slice" | "except" => format!("{op}:{}:{}:{}", h.wire(), key(), key()),
        "fetch_values" => format!(
            "{op}:{}:{}:{}:{}",
            h.wire(),
            key(),
            key(),
            c.pick(&["default", "raise"])
        ),
        "transform_keys" => {
            let mut map = Hash::default();
            for &(k, _) in &h.0 {
                if c.coin() {
                    map.insert(k, c.pick(&keys).into())
                }
            }
            format!(
                "{op}:{}:{}:{}",
                h.wire(),
                c.pick(&["block", "map"]),
                map.wire()
            )
        }
        "dig" => {
            let a = key();
            let b = key();
            let value = c.pick(&[
                "n".into(),
                format!("h1,{b},{}", c.pick(&atoms)),
                array(&c.list(&atoms, 7)),
            ]);
            if c.coin() {
                h.insert(a, value)
            }
            format!("{op}:{}:{a}:{b}", h.wire())
        }
        _ => format!("{op}:{}", h.wire()),
    }
}
pub(super) fn generate(c: &Case, f: &str) -> String {
    match f {
        "str_slice" => slice(c),
        "str_case" => format!(
            "{}:{}:{}",
            c.pick(&["upcase", "downcase", "swapcase", "capitalize"]),
            subject(c),
            c.pick(&["default", "ascii"])
        ),
        "str_format" => string_format(c),
        "format_encoding" => format_encoding(c),
        "join_encoding" => format!("{}:{}", c.int(0, 8), c.numbers(0, 24, 7)),
        "arr_ops" => array_ops(c),
        "num_ops" => num_ops(c),
        "hash_ops" => hash_ops(c),
        _ => unreachable!(),
    }
}
