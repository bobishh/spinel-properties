use super::{Case, wire};

pub const FAMILIES: &[&str] = &[
    "format_width",
    "format_named",
    "format_order",
    "format_special",
    "format_character",
    "format_radix",
    "format_string",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    let number = || c.int(-9999, 9999);
    match family {
        "format_width" => format!(
            "{}:{}:{}:{}",
            c.pick(&["%*.*d", "%+*.*d", "%0*.*d", "%*.*f"]),
            c.int(-10, 10),
            c.int(-3, 8),
            number()
        ),
        "format_named" => format!(
            "{}:{}:{}",
            c.pick(&["bare", "padded", "unknown", "repeat"]),
            number(),
            wire(&c.list(&["a", "é", "\0", " "], 4).concat())
        ),
        "format_order" => format!(
            "{}:{}:{}",
            c.pick(&["%2$d/%1$d", "%1$d/%1$x", "%1$d/%d", "%d/%1$d", "%3$d"]),
            number(),
            number()
        ),
        "format_special" => format!(
            "{}:{}",
            c.pick(&["%+08.2f", "% 8g", "%-9.3e", "%#.0f", "%A"]),
            c.pick(&["inf", "negative", "nan", "zero", "negative_zero"])
        ),
        "format_character" => format!(
            "{}:{}",
            c.pick(&["%c", "%3c", "%-3c"]),
            c.pick(&[
                "i0", "i65", "i128", "i255", "i256", "i-1", "i55296", "i1114112", "u", "uc3a9",
                "u6162", "bff"
            ])
        ),
        "format_radix" => format!(
            "{}:{}",
            c.pick(&["%#08x", "%#12.6B", "%#.4o", "%+08X", "%#b", "%.0x"]),
            number()
        ),
        "format_string" => format!(
            "{}:{}:{}",
            c.pick(&["%.*s", "%8.*s", "%-8.*s"]),
            c.int(-1, 7),
            c.pick(&["u", "u610062", "uf09f9982c3a9", "bff00", "b61c3a9", "uff"])
        ),
        _ => unreachable!(),
    }
}
