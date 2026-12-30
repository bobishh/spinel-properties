use super::Case;
type Choices = &'static [(&'static str, &'static str)];
struct Machine {
    initial: Choices,
    binding: &'static str,
    snapshot: &'static str,
    actions: Choices,
    edges: &'static [&'static str],
}
const ARRAYS: Choices = &[
    ("pair", "[1, 2]"),
    ("single", "[1]"),
    ("empty", "[]"),
    ("repeated", "[2, 1, 2]"),
];
const HASHES: Choices = &[
    ("pair", "{1 => 1, 2 => 2}"),
    ("single", "{1 => 1}"),
    ("empty", "{}"),
];
const NEXT: (&str, &str) = ("next", "x.next");
const PEEK: (&str, &str) = ("peek", "x.peek");
const REWIND: (&str, &str) = ("rewind", "x.rewind; :rewound");
const ALIAS: (&str, &str) = ("alias", "x = original");
const DUP: (&str, &str) = ("dup", "x = x.dup");
const FREEZE: (&str, &str) = ("freeze", "x.freeze");
const CLONE: (&str, &str) = ("clone", "x = x.clone");
const SIZE: (&str, &str) = ("size", "x.size");
const COPY: (&str, &str) = ("copy", "x.dup.class.name");
const CLONE_CLASS: (&str, &str) = ("clone", "x.clone.class.name");
const COPY_NEXT: (&str, &str) = ("copy_next", "x.dup.next");
const CLEAR_ORIGINAL: (&str, &str) = ("clear", "original.clear");
const RESET: (&str, &str) = ("reset", "x = original.each; :reset");
const FREEZE_ORIGINAL: (&str, &str) = ("freeze_original", "original.freeze");
const REPLACE: (&str, &str) = ("replace", "x.replace(original)");
const SELF_REPLACE: (&str, &str) = ("self_replace", "x.replace(x)");
const CLEAR: (&str, &str) = ("clear", "x.clear");
const SHIFT: (&str, &str) = ("shift", "x.shift");

pub const FAMILIES: &[&str] = &[
    "array_walk",
    "hash_walk",
    "hash_indexed",
    "nested_state",
    "hash_cursor",
    "array_state",
    "hash_state",
    "string_state",
    "cursor_state",
];
// Keep the same mutation in inline, stored and chained indexed walks.
macro_rules! indexed {
    ($source:literal) => {
        concat!(
            $source,
            ".map { |pair, i| original[2] = 9 if i == 0 && original.key?(2); pair }"
        )
    };
}
fn machine(name: &str) -> Machine {
    match name {
        "array_walk" => Machine {
            initial: ARRAYS,
            binding: "original.each",
            snapshot: "original",
            actions: &[
                NEXT,
                PEEK,
                REWIND,
                (
                    "sum",
                    "x.sum { |v| original[1] = 0 if v == 1 && original.size > 1; v }",
                ),
                (
                    "map",
                    "x.map { |v| original[1] = 4 if v == 1 && original.size > 1; v }",
                ),
                ("select", "x.select { |v| original.pop if v == 1; true }"),
                (
                    "reduce",
                    "x.reduce(0) { |n, v| original[1] = 3 if v == 1 && original.size > 1; n + v }",
                ),
            ],
            edges: &["peek,sum,next,next", "select", "map,reduce"],
        },
        "hash_walk" => Machine {
            initial: HASHES,
            binding: "original.each",
            snapshot: "original",
            actions: &[
                NEXT,
                PEEK,
                REWIND,
                (
                    "map",
                    "x.map { |k, v| original[2] = 0 if k == 1 && original.key?(2); v }",
                ),
                (
                    "sum",
                    "x.sum { |k, v| original[2] = 4 if k == 1 && original.key?(2); v }",
                ),
                ("delete", "x.map { |k, v| original.delete(2) if k == 1; v }"),
                ("insert", "x.map { |k, v| original[3] = 7; v }"),
                ("insert_after", "original[3] = 7"),
            ],
            edges: &["peek,map,next,next", "insert,insert_after", "sum,delete"],
        },
        "hash_indexed" => Machine {
            initial: HASHES,
            binding: "original.each_with_index",
            snapshot: "original",
            actions: &[
                NEXT,
                PEEK,
                REWIND,
                ("next_values", "x.next_values"),
                ("peek_values", "x.peek_values"),
                ("inline", indexed!("original.each_with_index")),
                ("stored", indexed!("x")),
                ("chained", indexed!("original.each.with_index")),
                (
                    "keys",
                    "original.each_key.with_index.map { |k, i| original.delete(2) if i == 0; k }",
                ),
                (
                    "values",
                    "original.each_value.with_index.map { |v, i| original[2] = 9 if i == 0 && original.key?(2); v }",
                ),
                (
                    "delete",
                    "x.map { |pair, i| original.delete(2) if i == 0; pair }",
                ),
                ("insert", "x.map { |pair, i| original[3] = 7; pair }"),
                ("update", "original[2] = 4 if original.key?(2)"),
            ],
            edges: &[
                "inline",
                "stored",
                "chained",
                "peek_values,inline,next_values",
                "next,update,next_values",
                "delete,rewind",
                "insert",
            ],
        },
        "nested_state" => Machine {
            initial: &[
                ("pair", "[\"a\".dup, \"b\".dup]"),
                ("single", "[\"a\".dup]"),
            ],
            binding: "original",
            snapshot: "original, x, original.equal?(x), original.frozen?, x.frozen?, original[0].equal?(x[0])",
            actions: &[
                ALIAS,
                DUP,
                FREEZE,
                CLONE,
                ("append", "x[0] << \"x\""),
                ("detach", "x[0] = \"z\".dup"),
                ("freeze_item", "original[0].freeze"),
                ("mutate_original", "original[0] << \"o\""),
                ("map", "x.map! { |v| v.upcase }"),
            ],
            edges: &["dup,append", "freeze,append", "dup,freeze_item,append"],
        },
        "hash_cursor" => Machine {
            initial: HASHES,
            binding: "original.each",
            snapshot: "original",
            actions: &[
                PEEK,
                NEXT,
                REWIND,
                SIZE,
                COPY,
                CLONE_CLASS,
                COPY_NEXT,
                CLEAR_ORIGINAL,
                RESET,
                ("update", "original[2] = 3"),
                ("insert", "original[3] = 4"),
                ("delete", "original.delete(2)"),
            ],
            edges: &["next,update,next", "next,insert", "peek,delete,next"],
        },
        "array_state" => Machine {
            initial: ARRAYS,
            binding: "original",
            snapshot: "original, x, original.equal?(x), original.frozen?, x.frozen?",
            actions: &[
                ALIAS,
                DUP,
                FREEZE,
                FREEZE_ORIGINAL,
                CLONE,
                REPLACE,
                SELF_REPLACE,
                CLEAR,
                ("push", "x << 3"),
                SHIFT,
                ("pop", "x.pop"),
                ("append_original", "original << 4"),
                ("reverse", "x.reverse!"),
                ("uniq", "x.uniq!"),
                ("map", "x.map! { |v| v + 1 }"),
                ("reject", "x.reject! { |v| v.even? }"),
                ("filter", "x.select! { |v| v > 1 }"),
                ("delete", "x.delete(2)"),
                ("block", "x.each_with_index.map { |v, i| v + i }"),
            ],
            edges: &[
                "freeze,self_replace",
                "dup,freeze_original,push",
                "freeze,dup,map",
            ],
        },
        "hash_state" => Machine {
            initial: HASHES,
            binding: "original",
            snapshot: "original, x, original.equal?(x), original.frozen?, x.frozen?",
            actions: &[
                ALIAS,
                DUP,
                FREEZE,
                FREEZE_ORIGINAL,
                CLONE,
                REPLACE,
                SELF_REPLACE,
                CLEAR,
                ("set", "x[2] = 3"),
                ("delete", "x.delete(1)"),
                SHIFT,
                ("update", "original[1] = 4"),
                ("merge", "x.merge!({2 => 3}) { |k, a, b| a + b }"),
                ("transform", "x.transform_values! { |v| v * 10 }"),
                ("fetch", "x.fetch(1) { 5 }"),
                ("reject", "x.delete_if { |k, v| v.even? }"),
                ("keep", "x.keep_if { |k, v| k == 1 }"),
            ],
            edges: &["freeze,replace", "dup,transform", "alias,merge,delete"],
        },
        "string_state" => Machine {
            initial: &[
                ("ascii", "[\"61\"].pack(\"H*\").force_encoding(\"UTF-8\")"),
                ("literal", "\"a\".dup"),
                (
                    "emoji",
                    "[\"f09f9982\"].pack(\"H*\").force_encoding(\"UTF-8\")",
                ),
                ("empty", "\"\".dup"),
                ("broken", "[\"80\"].pack(\"H*\").force_encoding(\"UTF-8\")"),
                ("binary", "\"abc\".b"),
            ],
            binding: "original",
            snapshot: "original.bytes, x.bytes, original.encoding.name, x.encoding.name, original.equal?(x), original.frozen?, x.frozen?",
            actions: &[
                ALIAS,
                DUP,
                FREEZE,
                FREEZE_ORIGINAL,
                CLONE,
                REPLACE,
                SELF_REPLACE,
                CLEAR,
                ("utf8", "x.force_encoding(\"UTF-8\")"),
                ("binary", "x.force_encoding(\"ASCII-8BIT\")"),
                ("valid", "x.valid_encoding?"),
                ("ascii", "x.ascii_only?"),
                ("append", "x << \"b\""),
                ("append_utf8", "x << \"é\""),
                ("scrub", "x.scrub! { |bad| \"?\" }"),
                ("bad_replacement", "x.scrub(\"\\x80\").bytes"),
                ("bin_replacement", "x.scrub(\"é\".b).bytes"),
                ("replace_a", "x.gsub!(\"a\") { \"A\" }"),
            ],
            edges: &[
                "valid,bad_replacement",
                "binary,utf8,bin_replacement",
                "dup,append_utf8",
            ],
        },
        "cursor_state" => Machine {
            initial: ARRAYS,
            binding: "original.each",
            snapshot: "original",
            actions: &[
                PEEK,
                NEXT,
                REWIND,
                SIZE,
                COPY,
                CLONE_CLASS,
                COPY_NEXT,
                CLEAR_ORIGINAL,
                RESET,
                ("push", "original << 3"),
                ("shift", "original.shift"),
                ("map", "x.map { |v| v * 2 }"),
                ("take", "x.take(1)"),
            ],
            edges: &["next,copy", "peek,shift,next", "next,rewind,next"],
        },
        _ => unreachable!(),
    }
}
const HEADER: &str = "# frozen_string_literal: true\n";
pub(super) fn generate(c: &Case, name: &str) -> String {
    let m = machine(name);
    let initial = c.pick(m.initial).0;
    let mut prefixes = vec![""; 3];
    prefixes.extend_from_slice(m.edges);
    let mut steps = c.pick(&prefixes).to_owned();
    for (op, _) in c.list(m.actions, 7) {
        if !steps.is_empty() {
            steps.push(',')
        }
        steps.push_str(op);
    }
    if steps.is_empty() {
        steps.push_str(c.pick(m.actions).0)
    }
    format!("{initial}:{steps}")
}
fn observe(expression: &str, snapshot: &str) -> String {
    format!(
        "begin\n  value = begin\n    {expression}\n  end\n  reply = value.inspect\nrescue StandardError => err\n  reply = err.class.name\nend\ntrace << [reply, {snapshot}].inspect"
    )
}
fn dispatch(var: &str, choices: &[(&str, &str)]) -> String {
    let mut code = format!("case {var}\n");
    for (name, expr) in choices {
        code.push_str(&format!("when \"{name}\" then {expr}\n"))
    }
    code + "else raise \"Unknown instruction\"\nend"
}
pub(super) fn program() -> String {
    let mut source = String::from(HEADER);
    let mut routes = Vec::new();
    for &name in FAMILIES {
        let m = machine(name);
        let initial = dispatch("key", m.initial);
        let step = observe(&dispatch("op", m.actions), m.snapshot).replace('\n', "\n    ");
        source += &format!(
            "def {name}(key, steps)\n  original = {initial}\n  x = {}\n  trace = []\n  steps.each do |op|\n    {step}\n  end\n  trace.join(\"|\")\nend\n\n",
            m.binding
        );
        routes.push((name, format!("{name}(fields[1], steps)")));
    }
    source.pop();
    let arms = routes
        .iter()
        .map(|(k, v)| (*k, v.as_str()))
        .collect::<Vec<_>>();
    source += "STDOUT.sync = true\nSTDIN.each_line do |line|\n  fields = line.chomp.split(\":\", -1)\n  steps = fields[2].split(\",\")\n  puts ";
    source + &dispatch("fields[0]", &arms) + "\nend\n"
}
// Only expressions from the worker's own tables may enter Ruby source.
pub fn standalone(input: &str) -> anyhow::Result<String> {
    let mut fields = input.splitn(3, ':');
    let name = fields.next().unwrap();
    anyhow::ensure!(FAMILIES.contains(&name), "Unknown state machine");
    let m = machine(name);
    let lookup = |choices: Choices, key: &str| {
        choices
            .iter()
            .find(|(k, _)| *k == key)
            .map(|(_, v)| *v)
            .ok_or_else(|| anyhow::anyhow!("Unknown instruction: {key}"))
    };
    let initial = lookup(m.initial, fields.next().unwrap_or_default())?;
    let mut code = format!(
        "{HEADER}original = {initial}\nx = {}\ntrace = []\n",
        m.binding
    );
    for op in fields.next().unwrap_or_default().split(',') {
        code += &observe(lookup(m.actions, op)?, m.snapshot);
        code.push('\n');
    }
    Ok(code + "puts trace.join(\"|\")\n")
}
