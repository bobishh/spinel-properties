use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "wide_bits",
    "float_clamp",
    "complex_coerce",
    "scanner_edit",
    "pread_buffer",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "wide_bits" => {
            let receiver = c.int(-1024, 1024);
            let low = c.int(0, 31);
            let index = c.pick(&["negative", "positive", "small"]);
            let sign = c.pick(&["plus", "minus"]);
            format!("{receiver}:{low}:{index}:{sign}")
        }
        "float_clamp" => {
            let kind = c.pick(&["integer", "float"]);
            let bounds = c.pick(&["inclusive", "exclusive"]);
            let x = c.int(-30, 30);
            let lo = c.int(-40, 40) as f64 / 2.0;
            let hi = c.int(-40, 40) as f64 / 2.0;
            format!("{kind}:{x}:{lo}:{hi}:{bounds}")
        }
        "complex_coerce" => {
            let (x, re) = (c.int(-50, 50), c.int(-100, 100));
            let im = c.pick(&[0, 0, 1, -1, 3]);
            let kind = c.pick(&["integer", "float"]);
            format!("{x}:{re}:{im}:{kind}")
        }
        "scanner_edit" => {
            // Keep the checkpoint on a character boundary in both strings.
            let n = c.int(1, 8);
            let prefix = || {
                (0..n)
                    .map(|_| c.pick(&["abcd", "éxy", "éé", "日x", "🙂"]))
                    .collect::<String>()
            };
            format!("{}:{}:{}", wire(&prefix()), wire(&prefix()), n * 4)
        }
        "pread_buffer" => {
            let text = || wire(&c.list(&["a", "b", "\0", "é", "日", "🙂"], 8).concat());
            let size = c.pick(&[0, 0, 1, 2, 5, 12]);
            let offset = c.int(-1, 10);
            format!("{}:{}:{size}:{offset}", text(), text())
        }
        _ => unreachable!(),
    }
}
