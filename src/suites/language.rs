use super::Case;

pub const FAMILIES: &[&str] = &[
    "writer_route",
    "nil_control",
    "boolean_trace",
    "unpack_rest",
    "ensure_flow",
    "pattern_guard",
];

pub(super) fn generate(c: &Case, family: &str) -> String {
    match family {
        "writer_route" => format!(
            "{}:{}",
            c.pick(&[
                "method",
                "safe",
                "send",
                "assign",
                "line_method",
                "line_send",
                "line_safe"
            ]),
            c.int(0, 512)
        ),
        "nil_control" => format!(
            "{}:{}",
            c.pick(&["return", "divide", "safe"]),
            c.extra(&[0, 0], c.int(-16, 16))
        ),
        "boolean_trace" => format!(
            "{}:{}:{}",
            c.pick(&["and", "or", "safe"]),
            c.int(0, 1),
            c.int(-128, 128)
        ),
        "unpack_rest" => format!(
            "{}:{}",
            c.pick(&["tail", "head", "nested"]),
            c.numbers(-9, 9, 8)
        ),
        "ensure_flow" => format!(
            "{}:{}",
            c.pick(&["raise", "return", "normal"]),
            c.int(-256, 256)
        ),
        "pattern_guard" => format!(
            "{}:{}:{}",
            c.pick(&["array", "hash"]),
            c.numbers(-20, 20, 7),
            c.int(-12, 12)
        ),
        _ => unreachable!(),
    }
}
