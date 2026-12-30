use super::{Case, wire};
pub const FAMILIES: &[&str] = &["time_ops", "set_ops", "struct_data", "parse_ops"];
const ATOMS: &[&str] = &[
    "n", "i-2", "i-1", "i0", "i1", "i2", "u", "u61", "u62", "uc3a9", "sa", "sb",
];
fn utc(c: &Case) -> String {
    let y = c.extra(
        &[
            1899, 1900, 1901, 1969, 1970, 1999, 2000, 2001, 2023, 2024, 2025,
        ],
        c.int(1890, 2040),
    );
    let mut days = vec![
        (1, 1),
        (1, 4),
        (2, 28),
        (3, 1),
        (3, 2),
        (6, 30),
        (12, 28),
        (12, 29),
        (12, 30),
        (12, 31),
    ];
    if matches!(y, 2000 | 2024) {
        days.extend([(2, 29); 2])
    }
    let (m, d) = c.extra(&days, (c.int(1, 12), c.int(1, 28)));
    let (h, min, s) = c.extra(
        &[
            (0, 0, 0),
            (1, 2, 3),
            (11, 59, 59),
            (12, 0, 0),
            (13, 10, 29),
            (23, 59, 59),
        ],
        (c.int(0, 23), c.int(0, 59), c.int(0, 59)),
    );
    format!("utc,{y},{m},{d},{h},{min},{s}")
}
fn epoch(c: &Case) -> String {
    let s = c.extra(
        &[
            -2203891200,
            -2203891199,
            -86401,
            -86400,
            -86399,
            -2,
            -1,
            0,
            1,
            86399,
            86400,
            946684799,
            946684800,
            951782400,
            1704067199,
            1704067200,
            1709164800,
            1735689599,
            1735689600,
        ],
        c.int(-2300000000, 1800000000),
    );
    let us = c.extra(
        &[
            -1000001, -999999, -500000, -1, 0, 1, 499999, 500000, 500001, 999999, 1000000,
        ],
        c.int(-1000000, 1000000),
    );
    format!("at,{s},{us}")
}
fn time(c: &Case) -> String {
    let op = c.pick(&[
        "utc", "at", "strftime", "+", "-offset", "-time", "<=>", "round", "floor", "ceil", "wday",
        "yday", "weekdays",
    ]);
    let t = match op {
        "utc" => utc(c),
        "at" => epoch(c),
        _ => c.pick(&[utc(c), epoch(c)]),
    };
    let prefix = format!("{op}:{t}");
    match op {
        "strftime" => {
            let mut formats = vec![
                "%Y %m %d %H %M %S %u %w %j %V %G %a %b %p %l %k %e %z %Z".to_owned(),
                "%Y-%m-%d %H:%M:%S %z %Z".into(),
                "%G-W%V-%u %j %w".into(),
                "%a %b %e %l %p %k".into(),
            ];
            formats.extend("YmdHMSuwjVGabplkezZ".chars().map(|x| format!("%{x}")));
            format!("{prefix}:{}", wire(&c.pick(&formats)))
        }
        "+" | "-offset" => format!(
            "{prefix}:{}",
            c.pick(&[
                "i-86400", "i-61", "i-1", "f-0.5", "f-0.125", "i0", "f0.125", "f0.5", "i1", "i61",
                "i86400"
            ])
        ),
        "-time" | "<=>" => format!("{prefix}:{}", c.pick(&[t.clone(), t, utc(c), epoch(c)])),
        "round" | "floor" | "ceil" => format!("{prefix}:{}", c.pick(&[-1, 0, 1, 2, 3, 6, 9])),
        _ => prefix,
    }
}
fn set(c: &Case) -> String {
    let op = c.pick(&[
        "|",
        "&",
        "-",
        "^",
        "==",
        "subset?",
        "proper_subset?",
        "superset?",
        "disjoint?",
        "include?",
        "flatten",
        "keep_if",
        "reject!",
    ]);
    let xs = || c.list(ATOMS, 6);
    let left = xs();
    let prefix = format!("{op}:{}", left.join(","));
    match op {
        "include?" | "keep_if" | "reject!" => {
            format!("{prefix}:{}", c.pick(&[ATOMS, &left].concat()))
        }
        "flatten" => format!("{prefix}:{}:{}", xs().join(","), xs().join(",")),
        _ => {
            let right = c.pick(&[
                left.iter().copied().rev().collect(),
                xs(),
                [left.clone(), xs()].concat(),
                left.get(1..).unwrap_or_default().to_vec(),
            ]);
            format!("{prefix}:{}", right.join(","))
        }
    }
}
fn record(c: &Case) -> String {
    let kind = c.pick(&["struct", "data"]);
    let mut ops = vec![
        "==",
        "eql?",
        "to_h",
        "deconstruct",
        "deconstruct_keys",
        "members",
    ];
    let other = if kind == "struct" {
        ops.extend(["to_a", "values_at", "dig"]);
        "data"
    } else {
        ops.push("with");
        "struct"
    };
    let op = c.pick(&ops);
    let atom = || c.pick(&[ATOMS, &["f0.5", "f1.5"]].concat());
    let (a, b) = (atom(), atom());
    let prefix = format!("{op}:{kind}:{a}:{b}");
    match op {
        "==" | "eql?" => {
            let k = c.pick(&[kind, kind, kind, other]);
            let (u, v) = c.pick(&[(a, b), (a, atom()), (atom(), b)]);
            format!("{prefix}:{k}:{u}:{v}")
        }
        "values_at" => {
            let idx = || c.pick(&[-4, -3, -2, -1, 0, 1, 2, 3]);
            format!("{prefix}:{}:{}", idx(), idx())
        }
        "dig" => format!(
            "{prefix}:{}:{}",
            c.pick(&[
                "i0", "i1", "i-1", "i-2", "i2", "sa", "sb", "smissing", "u62"
            ]),
            c.pick(&[-2, -1, 0, 1])
        ),
        "deconstruct_keys" => format!(
            "{prefix}:{}",
            c.pick(&[
                "all",
                "",
                "sa",
                "sb",
                "sb,sa",
                "smissing",
                "sa,smissing",
                "smissing,sb",
                "sa,sa",
                "i0",
                "u62"
            ])
        ),
        "with" => format!(
            "{prefix}:{}:{}:{}",
            c.pick(&["a", "b", "both", "none", "unknown"]),
            atom(),
            atom()
        ),
        _ => prefix,
    }
}
fn parse(c: &Case) -> String {
    let op = c.pick(&["hex", "oct", "to_f", "Integer", "Float", "sum"]);
    let corpus = &[
        "",
        " ",
        "\t\r\n",
        "+",
        "-",
        "+-1",
        "0",
        "-0",
        "-0.0",
        "  +12\t",
        "  -0xF\r\n",
        "1_2",
        "_12",
        "12_",
        "1__2",
        "+_1",
        "0_1",
        "00_7",
        "00",
        "012",
        "08",
        "09",
        "0x",
        "0xF",
        "0Xff",
        "0x_F",
        "-0xff",
        "0xffjunk",
        "0x1.fp3",
        "0x1p+2",
        "0b",
        "0b10",
        "0B11",
        "0b_1",
        "0b102",
        "0o",
        "0o77",
        "0O10",
        "0o8",
        "0d",
        "0d19",
        "0D07",
        "ff",
        "f_f",
        "z",
        "35z",
        "12junk",
        "1 2",
        "1,2",
        "\0",
        "\x0012",
        "12\0",
        "12\0x",
        ".5",
        "1.",
        "1.25",
        "1_2.3_4",
        "1._2",
        "1_.2",
        "1e2",
        "1e-2",
        "-.5E+2",
        "1e",
        "1e+",
        "1e_2",
        "1e1_0",
        "1e309",
        "-1e-999",
        "NaN",
        "Infinity",
        "1e2junk",
        "9223372036854775808",
        "-9223372036854775809",
        "0xffffffffffffffff",
        "\x0b\x0c 1 ",
        "é12",
        "１２",
        "🙂",
    ];
    let mut pool = corpus.iter().map(|s| wire(s)).collect::<Vec<_>>();
    let fragments = [
        " ", "\t", "_", "+", "-", "0", "0x", "0b", "0o", "0d", "1", "8", "a", "z", ".", "e", "e+",
        "\0",
    ];
    pool.extend([
        "bff".into(),
        "b3132ff".into(),
        wire(&"é".repeat(200)),
        wire(&"9".repeat(100)),
        wire(&c.list(&fragments, 9).concat()),
    ]);
    let prefix = format!("{op}:{}", c.pick(&pool));
    match op {
        "Integer" => format!("{prefix}:{}", c.pick(&[0, 0, 0, 2, 8, 10, 10, 16, 16, 36])),
        "sum" => format!("{prefix}:{}", c.pick(&[0, 1, 4, 8, 16, 32, 64])),
        _ => prefix,
    }
}
pub(super) fn generate(c: &Case, f: &str) -> String {
    match f {
        "time_ops" => time(c),
        "set_ops" => set(c),
        "struct_data" => record(c),
        "parse_ops" => parse(c),
        _ => unreachable!(),
    }
}
