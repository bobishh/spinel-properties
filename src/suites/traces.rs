use super::Suite;

// A probe observes a short, bounded trace. Keep Set and the general value
// encoder out of these programs because they change boxed method dispatch.
macro_rules! trace_suite {
    ($name:ident, $($family:literal => [$($op:literal),+]),+ $(,)?) => {
        trace_suite!(@sources $name [concat!("../../suites/", stringify!($name), ".rb")],
                     $($family => [$($op),+]),+);
    };
    (@sources $name:ident [$($file:expr),+], $($family:literal => [$($op:literal),+]),+ $(,)?) => {
        pub(super) mod $name {
            use super::Suite;

            pub const SUITE: Suite = Suite {
                name: stringify!($name),
                families: &[$($family),+],
                generate: |c, family| {
                    let operations: &[&str] = match family {
                        $($family => &[$($op),+],)+
                        _ => unreachable!(),
                    };
                    let a = c.int(-127, 127);
                    let b = c.extra(&[a, 0, 1, -1], c.int(-127, 127));
                    let op = c.pick(operations);
                    let (a, b, k) = super::trace_values(family, op, a, b, c.int(0, 7));
                    format!("{op}:{a}:{b}:{k}")
                },
                program: || [
                    "# frozen_string_literal: true",
                    $(include_str!($file),)+
                    include_str!("../../lib/trace.rb"),
                    include_str!("../../lib/worker.rb")
                ].join("\n"),
            };

            #[test]
            fn covers_each_form() {
                $(crate::tests::check_forms(SUITE.name, $family, &[$($op),+]);)+
            }
        }
    };
}

trace_suite!(writes,
    "indexed_write" => ["or", "and", "add", "bad_index", "raise_rhs"],
    "attribute_write" => ["or", "and", "add", "raise_rhs"],
    "unpack_convert" => ["assign", "splat", "multi"],
    "capture_write" => ["local", "shadow", "nested"],
    "slice_write" => ["range", "start", "self", "frozen"],
);

trace_suite!(arguments,
    "optional_value" => ["absent", "nil", "false", "given"],
    "keyword_value" => ["absent", "nil", "false", "given", "rest"],
    "delegate_call" => ["forward", "explicit", "split"],
    "splat_convert" => ["array", "missing", "bad"],
    "block_arity" => ["lambda", "proc", "strict"],
);

trace_suite!(exits,
    "ensure_priority" => ["value", "return", "raise", "both"],
    "retry_limit" => ["once", "twice", "never"],
    "rescue_select" => ["argument", "runtime", "zero", "success"],
    "loop_control" => ["next", "break", "redo"],
    "transfer" => ["caught", "missed", "nested"],
);

trace_suite!(objects,
    "virtual_call" => ["base", "child", "inherited"],
    "super_call" => ["implicit", "explicit", "block"],
    "method_alias" => ["original", "snapshot", "bound"],
    "object_copy" => ["dup", "clone", "clone_thawed"],
    "order_value" => ["between", "clamp", "min", "max"],
);

trace_suite!(patterns,
    "hash_match" => ["required", "exact", "remainder"],
    "pin_match" => ["pair", "head", "nested"],
    "match_protocol" => ["positional", "keys", "rest"],
    "branch_value" => ["nil", "false", "number", "text"],
    "case_sequence" => ["first", "middle", "last", "missing"],
);

trace_suite!(tables,
    "hash_default" => ["read", "fetch", "nil", "false"],
    "key_identity" => ["equal", "distinct", "same"],
    "mutation_lookup" => ["before", "rehash", "delete"],
    "merge_trace" => ["copy", "inplace", "fail"],
    "hash_select" => ["delete_if", "keep_if", "reject", "select"],
);

trace_suite!(ordering,
    "sort_trace" => ["sort", "minmax", "min", "max", "fail"],
    "array_axes" => ["flatten", "transpose", "product", "zip"],
    "lazy_trace" => ["map", "filter", "drop"],
    "predicate_trace" => ["any", "all", "none", "one"],
    "range_time" => ["member", "cover", "last"],
);

trace_suite!(numbers,
    "round_places" => ["round", "ceil", "floor", "truncate"],
    "signed_zero" => ["positive", "negative", "tiny"],
    "float_special" => ["infinity", "nan", "subnormal", "max"],
    "rational_round" => ["round", "ceil", "floor", "truncate"],
    "step_size" => ["ascending", "descending", "exclusive"],
);

trace_suite!(strings,
    "match_state" => ["nested", "failed", "scan"],
    "match_captures" => ["offset", "byteoffset", "values"],
    "splice_bytes" => ["replace", "insert", "negative", "invalid"],
    "symbol_text" => ["suffix", "prefix", "slice"],
    "normalization" => ["nfc", "nfd", "nfkc", "nfkd"],
);

trace_suite!(expressions,
    "interpolation" => ["normal", "nil", "raises"],
    "hash_spread" => ["before", "after", "bad"],
    "defined_read" => ["ivar", "constant", "method"],
    "conditional_loop" => ["while", "until", "post", "break"],
    "for_scope" => ["empty", "each", "for", "break"],
);

trace_suite!(binding_state,
    "yield_route" => ["yield", "call", "none", "nil"],
    "closure_pair" => ["read", "left", "right", "alternate"],
    "state_scope" => ["shared", "replace", "untouched"],
    "safe_writer" => ["nil", "false", "write", "raises"],
    "visibility" => ["self", "other", "protected", "public"],
);

trace_suite!(protocols,
    "class_choice" => ["first", "second"],
    "coercion_op" => ["add", "less", "bad", "raises"],
    "range_stride" => ["closed", "open"],
    "custom_key" => ["equal", "different", "duplicate"],
    "aggregate" => ["sum", "subtract", "stop", "empty"],
);

trace_suite!(buffers,
    "concat_trace" => ["self", "later", "frozen"],
    "encode_choice" => ["valid", "invalid", "replace", "undefined"],
    "match_snapshot" => ["replace", "clear", "append"],
    "duplex_io" => ["read", "zero", "write", "closed"],
    "find_window" => ["prefix", "suffix", "two", "guard"],
);

trace_suite!(scalars,
    "float_bits" => ["positive", "negative", "subnormal", "normal"],
    "rng_relation" => ["replay", "copy", "unit", "empty"],
);

trace_suite!(regressions,
    "block_default" => ["bool", "number", "nil"],
    "boolean_order" => ["sort", "max", "minmax"],
    "indexed_rest" => ["offset", "plain", "each"],
    "search_rest" => ["upper", "threshold"],
    "line_limits" => ["nil_limit", "separator", "limit"],
);

trace_suite!(review_calls,
    "nullable_exit" => ["safe", "clamp", "divide", "return"],
    "arity_exit" => ["normal", "raise", "return"],
    "radix_conversion" => ["integer", "string", "direct", "invalid"],
);

trace_suite!(review_dispatch,
    "queue_sequence" => ["queue", "array"],
    "slice_effects" => ["mutate", "raise", "float", "invalid"],
    "captured_key" => ["change", "missing", "nil_receiver", "shadow"],
);

trace_suite!(review_bytes,
    "integer_text" => ["decimal", "radix", "inspect"],
    "quoted_bytes" => ["escape", "quote", "binary"],
    "complemented_bytes" => ["plain", "squeeze", "wide", "control"],
    "scrub_callback" => ["replace", "append", "plain", "invalid"],
);

trace_suite!(review_bounds,
    "descending_member" => ["inclusive", "exclusive", "binary", "long"],
    "hex_boundary" => ["subnormal", "tie", "max", "nul", "unsigned", "separator"],
    "clamp_pair" => ["upper", "lower", "negative"],
);

trace_suite!(review_cursors,
    "pending_feed" => ["each", "keys", "values", "peek"],
    "nested_stop" => ["chain", "product", "to_enum", "raise"],
    "deferred_size" => ["append", "delete", "none"],
);

trace_suite!(review_yields,
    "indexed_hash" => ["one", "two", "rest", "pair"],
    "named_cursor" => ["convert", "symbol", "mutable", "invalid"],
);

// Build each control twice, with identical operations and one extra source file.
macro_rules! context_pair {
    ($solo:ident, $paired:ident, $family:literal, $other:literal, [$($op:literal),+]) => {
        trace_suite!($solo, $family => [$($op),+]);
        trace_suite!(@sources $paired [
            concat!("../../suites/", stringify!($paired), ".rb"),
            concat!("../../suites/", stringify!($solo), ".rb")
        ], $other => [$($op),+]);
    };
}
context_pair!(
    review_context,
    review_neighbor,
    "map_slices",
    "neighbor_map_slices",
    ["map", "collect"]
);
context_pair!(
    review_store,
    review_other_store,
    "typed_store",
    "neighbor_typed_store",
    ["append"]
);

trace_suite!(review_guards,
    "optional_bigint" => ["or", "and"],
    "transform_receiver" => ["keys", "values"],
);

// Keep unused trace slots constant so they cannot inflate unique request counts.
fn trace_values(family: &str, op: &str, a: i64, b: i64, k: i64) -> (i64, i64, i64) {
    match (family, op) {
        ("regexp_modifiers", _) | ("float_label", "zero" | "negative_zero") => (0, 0, 0),
        ("regexp_bytes" | "byterindex_conversion", _) => (0, 0, k),
        ("setbyte_conversion", _) => (if k == 0 { 90 } else { a }, 0, k),
        ("float_label", "fraction") | ("product_size", "empty") => (a, 0, 0),
        ("float_label", "exponent") => (0, b, 0),
        ("yielder_rescue", "normal" | "escape") => (a, 0, 0),
        ("fiber_after", "return") => (0, b, k),
        ("fiber_after", "raise") | ("random_samples", "bytes") => (a, 0, k),
        ("yielder_rescue", _) | ("random_ranges", "limit") | ("random_samples", "shuffle") => {
            (a, b, 0)
        }
        ("zero_keys", _) => (a, b, k % 2),
        ("product_size", _) => (a, b, k.min(2)),
        _ => (a, b, k),
    }
}

trace_suite!(comparison_details,
    "comparison_error" => ["lt", "le", "gt", "ge", "nullable", "upto", "downto", "next", "size"],
);

trace_suite!(generator_cleanup,
    "yielder_rescue" => ["normal", "recover", "repeat", "escape"],
);

trace_suite!(product_bounds,
    "product_size" => ["finite", "infinite", "reverse", "unknown", "empty"],
);

trace_suite!(regexp_sources,
    "regexp_bytes" => ["binary", "utf8", "fixed", "none"],
    "regexp_modifiers" => ["ascii", "u", "n", "e", "s", "escape", "unicode", "literal"],
);

trace_suite!(float_output,
    "float_label" => ["zero", "negative_zero", "fraction", "exponent"],
);

trace_suite!(conversion_effects,
    "setbyte_conversion" => ["grow", "shrink", "stable"],
    "byterindex_conversion" => ["grow", "shrink", "stable"],
);

trace_suite!(fill_effects,
    "fill_freeze" => ["first", "later", "never", "before"],
);

trace_suite!(queue_lifecycle,
    "closed_fifo" => ["push", "enq", "append"],
);

trace_suite!(fiber_lifecycle,
    "fiber_after" => ["return", "yield", "raise"],
);

trace_suite!(random_laws,
    "random_ranges" => ["inclusive", "exclusive", "float", "open_float", "limit"],
    "random_samples" => ["sample", "shuffle", "bytes"],
);

trace_suite!(zero_hash,
    "zero_keys" => ["struct", "data"],
);

trace_suite!(block_effects,
    "default_reentry" => ["store", "raise", "replace"],
    "lazy_replay" => ["map", "select", "raise"],
    "delete_interrupt" => ["normal", "break", "raise"],
);
