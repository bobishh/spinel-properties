use super::Case;
pub const FAMILIES: &[&str] = &[
    "civil_valid",
    "civil_ordinal",
    "civil_commercial",
    "civil_julian",
    "civil_step",
    "civil_shift",
    "civil_year",
    "civil_iso",
    "civil_zone",
];
pub(super) fn generate(c: &Case, _family: &str) -> String {
    let y = c.extra(
        &[1582, 1700, 1900, 2000, 1970, 2024, 2100],
        c.int(1400, 2500),
    );
    let m = c.extra(&[0, 1, 2, 10, 12, 13, -1], c.int(1, 12));
    let d = c.extra(&[0, 1, 29, 30, 31, 32, -1], c.int(1, 31));
    format!("{y}:{m}:{d}:{}", c.int(-12, 12))
}
