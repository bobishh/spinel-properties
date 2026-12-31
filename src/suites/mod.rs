mod arity;
mod boundaries;
mod chains;
mod collections;
mod compatibility;
mod deferred;
mod dispatch;
mod encoding;
mod language;
mod limits;
mod records;
mod sequences;
mod state;
mod string_edges;
mod text;
mod traces;
mod values;
mod walks;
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
];

impl Suite {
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
