mod arity;
mod boundaries;
mod chains;
mod civil_date;
mod clock_parts;
mod col_array;
mod col_edit;
mod col_enum;
mod col_group;
mod col_hash;
mod col_lazy;
mod col_range;
mod col_set;
mod collections;
mod compatibility;
mod data_objects;
mod deferred;
mod dispatch;
mod encoding;
mod exceptions;
mod feedback;
mod fiber_ops;
mod floating;
mod flow_more;
mod fractions;
mod hash_guard;
mod imaginary;
mod integer_div;
mod json_value;
mod lang_closures;
mod lang_control;
mod lang_forward;
mod lang_ivars;
mod lang_match;
mod lang_methods;
mod lang_modules;
mod lang_params;
mod lang_scope;
mod language;
mod limits;
mod math_exact;
mod math_functions;
mod memory_read;
mod memory_write;
mod path_strings;
mod postpack;
mod queue_ops;
mod records;
mod safe_mapping;
mod seeded;
mod sequences;
mod state;
mod string_edges;
mod string_keys;
mod struct_fields;
mod text;
mod traces;
mod transform_effects;
mod txt_binary;
mod txt_captures;
mod txt_encoding;
mod txt_format;
mod txt_mutation;
mod txt_regexp;
mod txt_scanner;
mod txt_symbol;
mod txt_unicode;
mod values;
mod walks;
mod whole;
mod wide_complex;
mod wide_walk;
mod yields;

use hegel::{Database, Hegel, Settings, TestCase, generators as g};
pub use state::standalone;

pub struct Suite {
    pub name: &'static str,
    pub families: &'static [&'static str],
    generate: fn(&Case, &str) -> String,
    program: fn() -> String,
}

macro_rules! suite {
    ($name:ident, $source:expr) => {
        Suite {
            name: stringify!($name),
            families: $name::FAMILIES,
            generate: $name::generate,
            program: $source,
        }
    };
}
macro_rules! worker {
    ($name:ident) => {
        suite!($name, || [
            include_str!("../../lib/fields.rb"),
            include_str!(concat!("../../suites/", stringify!($name), ".rb")),
            include_str!("../../lib/worker.rb")
        ]
        .join("\n"))
    };
}
mod complex_limit {
    pub(super) use super::boundaries::generate;
    pub const FAMILIES: &[&str] = &["compare_limit"];
}
mod match_range {
    pub(super) use super::txt_captures::generate;
    pub const FAMILIES: &[&str] = &["capture_slice"];
}
pub static SUITES: &[Suite] = &[
    suite!(text, || include_str!("../../suites/text.rb").into()),
    worker!(collections),
    worker!(sequences),
    worker!(records),
    suite!(state, state::program),
    worker!(encoding),
    worker!(compatibility),
    worker!(string_edges),
    worker!(boundaries),
    worker!(dispatch),
    worker!(chains),
    worker!(walks),
    worker!(language),
    worker!(values),
    worker!(limits),
    worker!(deferred),
    worker!(yields),
    suite!(arity, || [
        include_str!("../../suites/arity.rb"),
        include_str!("../../lib/worker.rb")
    ]
    .join("\n")),
    traces::writes::SUITE,
    traces::arguments::SUITE,
    traces::exits::SUITE,
    traces::objects::SUITE,
    traces::patterns::SUITE,
    traces::tables::SUITE,
    traces::ordering::SUITE,
    traces::numbers::SUITE,
    traces::strings::SUITE,
    traces::expressions::SUITE,
    traces::binding_state::SUITE,
    traces::protocols::SUITE,
    traces::buffers::SUITE,
    traces::scalars::SUITE,
    traces::regressions::SUITE,
    traces::review_calls::SUITE,
    traces::review_dispatch::SUITE,
    traces::review_bytes::SUITE,
    traces::review_bounds::SUITE,
    traces::review_cursors::SUITE,
    traces::review_yields::SUITE,
    traces::review_context::SUITE,
    traces::review_neighbor::SUITE,
    traces::review_store::SUITE,
    traces::review_other_store::SUITE,
    traces::review_guards::SUITE,
    worker!(feedback),
    worker!(hash_guard),
    worker!(postpack),
    worker!(flow_more),
    worker!(transform_effects),
    worker!(safe_mapping),
    worker!(string_keys),
    worker!(wide_walk),
    worker!(col_edit),
    worker!(col_array),
    worker!(col_hash),
    worker!(col_enum),
    worker!(col_group),
    worker!(col_lazy),
    worker!(col_set),
    worker!(col_range),
    worker!(lang_params),
    worker!(lang_closures),
    worker!(lang_methods),
    worker!(lang_modules),
    worker!(lang_forward),
    worker!(lang_control),
    worker!(lang_match),
    worker!(lang_ivars),
    worker!(lang_scope),
    worker!(txt_mutation),
    worker!(txt_unicode),
    worker!(txt_symbol),
    worker!(txt_encoding),
    worker!(txt_captures),
    worker!(txt_regexp),
    worker!(txt_binary),
    worker!(txt_format),
    worker!(txt_scanner),
    worker!(whole),
    worker!(integer_div),
    worker!(floating),
    worker!(fractions),
    worker!(imaginary),
    worker!(math_exact),
    worker!(math_functions),
    worker!(clock_parts),
    worker!(civil_date),
    worker!(memory_read),
    worker!(memory_write),
    worker!(path_strings),
    worker!(json_value),
    worker!(struct_fields),
    worker!(data_objects),
    worker!(exceptions),
    worker!(fiber_ops),
    worker!(queue_ops),
    worker!(seeded),
    worker!(match_range),
    worker!(complex_limit),
    worker!(wide_complex),
    traces::comparison_details::SUITE,
    traces::generator_cleanup::SUITE,
    traces::product_bounds::SUITE,
    traces::regexp_sources::SUITE,
    traces::float_output::SUITE,
    traces::conversion_effects::SUITE,
    traces::fill_effects::SUITE,
    traces::queue_lifecycle::SUITE,
    traces::fiber_lifecycle::SUITE,
    traces::random_laws::SUITE,
    traces::zero_hash::SUITE,
    traces::block_effects::SUITE,
];

impl Suite {
    pub fn is_review(&self) -> bool {
        self.name.starts_with("review_")
    }

    pub fn effective_seed(&self, base: u64, index: usize) -> u64 {
        // Paired review programs must receive identical draws, regardless of selection.
        // A compiler regression should not take neighboring families down with it.
        // A split worker keeps its original stream so existing seeds still replay.
        let index = match self.name {
            "complex_limit" => SUITES.iter().position(|s| s.name == "boundaries").unwrap(),
            "match_range" => SUITES
                .iter()
                .position(|s| s.name == "txt_captures")
                .unwrap(),
            _ => index,
        };
        if self.is_review() {
            base
        } else {
            base + index as u64
        }
    }

    pub fn source(&self) -> String {
        (self.program)()
    }
    pub fn requests(&self, family: &str, seed: u64, cases: u64) -> Vec<String> {
        let mut requests = Vec::new();
        let settings = Settings::new()
            .database(Database::Disabled)
            .seed(Some(seed))
            .test_cases(cases);
        Hegel::new(|tc| {
            let fields = (self.generate)(&Case(tc), family);
            requests.push(format!("{family}:{fields}"));
        })
        .settings(settings)
        .run();
        requests
    }
}

struct Case(TestCase);
impl Case {
    fn pick<T: Clone + Send + Sync>(&self, pool: &[T]) -> T {
        self.0.draw_silent(g::sampled_from(pool))
    }
    fn coin(&self) -> bool {
        self.pick(&[false, true])
    }
    fn int(&self, min: i64, max: i64) -> i64 {
        self.0
            .draw_silent(g::integers().min_value(min).max_value(max))
    }
    fn list<T: Clone + Send + Sync>(&self, pool: &[T], max: usize) -> Vec<T> {
        self.0
            .draw_silent(g::vecs(g::sampled_from(pool)).max_size(max))
    }
    fn numbers(&self, min: i64, max: i64, size: usize) -> String {
        let ns = self
            .0
            .draw_silent(g::vecs(g::integers().min_value(min).max_value(max)).max_size(size));
        csv(&ns)
    }
    fn text(&self, examples: &[&str], tokens: &[&str], max: usize) -> String {
        let random = self.list(tokens, max).concat();
        self.extra(examples, random.as_str()).to_owned()
    }
    fn extra<T: Clone + Send + Sync>(&self, pool: &[T], last: T) -> T {
        let mut all = pool.to_vec();
        all.push(last);
        self.pick(&all)
    }
}

fn csv<T: ToString>(xs: &[T]) -> String {
    xs.iter()
        .map(ToString::to_string)
        .collect::<Vec<_>>()
        .join(",")
}
fn wire(s: &str) -> String {
    format!("u{}", hex::encode(s))
}
fn binary(bytes: &[u8]) -> String {
    format!("b{}", hex::encode(bytes))
}
fn latin1(s: &str) -> Vec<u8> {
    s.chars().map(|c| u8::try_from(c).unwrap_or(255)).collect()
}
