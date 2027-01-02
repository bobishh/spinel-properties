use super::Case;
pub const FAMILIES: &[&str] = &[
    "rng_equality",
    "rng_clone",
    "rng_integer",
    "rng_limit",
    "rng_string",
    "rng_float",
    "rng_array",
];
pub(super) fn generate(c: &Case, family: &str) -> String {
    let n = match family {
        "rec_index" | "rec_values" => c.int(-4, 4),
        _ => c.int(0, 16),
    };
    format!("{}:{}:{n}", c.int(-128, 128), c.int(-40, 100))
}
