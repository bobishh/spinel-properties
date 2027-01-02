use super::Case;
pub const FAMILIES: &[&str] = &[
    "clock_calendar",
    "clock_time",
    "clock_days",
    "clock_fraction",
    "clock_round",
    "clock_to_a",
    "clock_zone",
    "clock_offset",
    "clock_delta",
    "clock_text",
    "clock_at",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let s = c.extra(
        &[
            -2208988800,
            -1,
            0,
            1,
            951782400,
            1609459199,
            2147483648,
            4102444800,
        ],
        c.int(-3000000000, 5000000000),
    );
    let b = c.extra(
        &[0, 1, -1, 123456789, 999999999, 1000000000],
        c.int(-1000000000, 1000000000),
    );
    format!("{s}:{b}:{}", c.int(-5, 12))
}
