# spinel-properties

Compare the same Ruby program under [Spinel](https://github.com/matz/spinel) and the CRuby release targeted by Fluxpinel. [Hegel](https://docs.rs/hegeltest/) generates inputs outside the compiler. Each suite compiles once, then two long-lived processes answer the same requests. The runner records disagreements and keeps sampling.

## Run

Use stable Rust and a [built Spinel checkout](https://github.com/matz/spinel#building). Put the exact CRuby release shown by `fluxpinel --version` on `PATH` for tests, examples and coverage. This revision targets **CRuby 4.0.10**. Keep `RUBY` pointed at the same interpreter. The runner links the official Hegel Rust crate. The Ruby probes have no dependency on Hegel.

For the packaged AOT and Fluxpinel comparison, run the following from this directory. Set `AOT` and `FLUXPINEL` to absolute paths from one checkout. The [replay script](./replay.sh) checks the selected CRuby against the Fluxpinel target before starting either survey. By default it runs all 582 families with `EXACT_ENCODING=1`, `STRICT=1`, 1000 cases and seed 20270102. Set `EXACT_ENCODING=0` explicitly only to reproduce historical encoding comparisons.

```sh
RUBY="$(command -v ruby)" \
AOT=/path/to/spinel/bin/spinel \
FLUXPINEL=/path/to/spinel/fluxpinel/build/fluxpinel \
./replay.sh
```

For direct runs, select [exact string encodings](coverage/exact.md) explicitly. A direct Fluxpinel run checks the reported target before starting workers. AOT alone does not report a Ruby target, so check against the matching Fluxpinel build first. See [CRuby call coverage](coverage/trace.md) for tracing the same exported programs.

~~~sh
export EXACT_ENCODING=1
cargo test --release --locked
cargo build --release --locked
target/release/spinel-properties --list
CASES=1000 SEED=20608 target/release/spinel-properties
bash examples.sh
~~~

A direct run without arguments compares 580 families. Use `--list` to list all 582 names and `--all` to include the two compiler regression families, `compare_limit` and `comparison_error`. Selecting a family by name compiles its entire suite. A failed compilation is recorded separately from a mismatched answer. The paired run uses `--int-overflow=promote` for AOT. With that flag, `capture_slice` can also fail to compile. Use `--export EMPTY_DIR 64 --all` to export up to 64 distinct requests per family for tracing.

Pass family names to narrow the run. Set `SPINEL` to a specific compiler executable, `RUBY` to the reference interpreter for the survey, or `REPORTS` to an output directory. Set `FLUXPINEL` to the path of the Fluxpinel executable to run the same suites directly in the interpreter. This takes precedence over `SPINEL`. The report records the selected executable’s version. The standalone examples use `spinel diff` and the Ruby on PATH. Each invocation writes fresh reports under `examples-*` in the output directory.

```sh
target/release/spinel-properties clusters literal binary
CASES=10000 SEED=1270309 target/release/spinel-properties --all
CASES=10000 SEED=1270309 target/release/spinel-properties indexed_rest search_rest boolean_order line_limits block_default
CASES=6000 SEED=21191 target/release/spinel-properties join_encoding
CASES=5000 SEED=21191 target/release/spinel-properties scrub_boxed str_scrub_conv
CASES=1000 SEED=21196 target/release/spinel-properties array_walk hash_walk hash_cursor
target/release/spinel-properties hash_cursor cursor_state nested_state
CASES=5000 SEED=21428 target/release/spinel-properties hash_indexed format_encoding
CASES=5000 SEED=21187 target/release/spinel-properties slice_literal sub_encoding join_numeric join_coercion
CASES=5000 SEED=13566 target/release/spinel-properties wide_bits float_clamp complex_coerce scanner_edit pread_buffer
CASES=10000 SEED=730131 target/release/spinel-properties first_join escape_label sub_tail complement append_guard scrub_argument copy_scan
CASES=10000 SEED=730131 target/release/spinel-properties nullable_call radix compare_limit hex_float range_member
CASES=10000 SEED=730131 target/release/spinel-properties slice_length pop_flag io_assignment fetch_binding enum_method fill_length transform_count call_arity
CASES=10000 SEED=931207 target/release/spinel-properties escape_pipeline escaped_scan scrub_origin scrub_ascii pack_target mixed_bound
CASES=10000 SEED=931207 target/release/spinel-properties array_future hash_future hash_insert stored_index symbol_range closed_queue
CASES=10000 SEED=931207 target/release/spinel-properties writer_route nil_control boolean_trace unpack_rest ensure_flow pattern_guard
CASES=10000 SEED=931207 target/release/spinel-properties rational_ops integer_division complex_parts float_relation calendar stream_offset
CASES=10000 SEED=931207 target/release/spinel-properties lazy_limit stored_bound range_convert
CASES=10000 SEED=931207 target/release/spinel-properties deferred_hash boxed_walk transform_arity
CASES=10000 SEED=931207 target/release/spinel-properties yield_shape yield_reply
FLUXPINEL=fluxpinel CASES=10000 SEED=931207 target/release/spinel-properties yield_shape yield_reply
STRICT=1 target/release/spinel-properties array_state
spinel diff examples/frozen_append.rb
```

The default direct survey collects differences as data. Use `STRICT=1` to exit with status 1 on any difference. The packaged replay defaults to strict mode and returns the higher status of the two runs. Set `STRICT=0` to collect differences without failing the replay. Build failures and worker errors exit with status 2 in either mode. Both workers must terminate each reply with LF or CRLF. A partial line at EOF is a worker error and does not count as a draw. If a suite fails to compile, the runner records its name, selected families and error in `buildErrors`, lists those families separately in the summary and continues with the next suite. Never count a failed build as an agreement. Each worker must return exactly one reply per request. After the last comparison or reduction, the runner closes both input streams and allows ten seconds for both workers to close stdout and exit successfully. Missing or extra replies, timeouts and failed exits appear in `workerError`. A shutdown error has an empty `input` because it applies to the whole family.

## Standalone API probes

Use [the API probe runner](coverage/probes.md) to select a method, a group or a library load. The 1,247 method programs declare 21,805 distinct targets. Another 112 programs check library loading. These run in fresh processes separately from Hegel. To locate the source of a particular method, run `ruby coverage/probes.rb --list 'Array#collect'`.

## Review checks

Use the same seed, case count and compiler options on the base and the proposed change. The normal survey and `--all` include the 24 review families. To run just those families locally, pass `--review`.

~~~sh
CASES=10000 SEED=310177 SPINEL=/path/to/base/bin/spinel target/release/spinel-properties --review
CASES=10000 SEED=310177 SPINEL=/path/to/branch/bin/spinel target/release/spinel-properties --review
STRICT=1 CASES=10000 SEED=310177 target/release/spinel-properties pending_feed nested_stop deferred_size
~~~

For each changed family, compare the examples as well as the counts. Check effects committed before an exception and the next operation on the same object. A build error or a missing reply leaves a gap. Use `STRICT=1` on families expected to agree.

| Programs | Observations |
|---|---|
| [Guards](suites/review_guards.rb) | Zero and nil in short-circuit expressions with large integers, plus method names and block calls when a Hash transform receives the wrong object |
| [Calls](suites/review_calls.rb) and [dispatch](suites/review_dispatch.rb) | Early return, exceptions, safe navigation, radix conversion, Array versus Queue, destructive slicing and a captured Hash key |
| [Strings](suites/review_bytes.rb) | Exact encoding and bytes of integer output, Regexp escaping, complemented translations and mutation during scrub |
| [Boundaries](suites/review_bounds.rb) | Descending string ranges, signed hex Float bit patterns and the same mixed range inline and stored near ±2⁵³ |
| [Cursors](suites/review_cursors.rb) and [yields](suites/review_yields.rb) | Pending feed after exhaustion, insertion after stopping a nested walk, size before a deferred error, live Hash reads and converting a method name |
| [Hash walk](suites/review_context.rb) with and without [another iterator](suites/review_neighbor.rb) | Compare `map_slices` and `neighbor_map_slices` to detect helper loading that depends on another call site |
| [Array store](suites/review_store.rb) with and without [another class](suites/review_other_store.rb) | Compare `typed_store` and `neighbor_typed_store` to detect interference between unrelated classes with the same accessors |

The paired programs share a source fragment. The neighbor variant prepends a second fragment before compiling. Both variants receive the same generated fields and run against their own CRuby reference. Keep the two pairs in separate programs so one control cannot change the other.

## What the probes observe

| Suite | Coverage |
| --- | --- |
| [Text](src/suites/text.rs) | Bounded regexps, captures, offsets, graphemes, zero-width matches, replacement bytes, literal search, partition, split and pack |
| [Collections](src/suites/collections.rs) | String slices, case and formatting, Array and Hash operations, arithmetic |
| [Sequences](src/suites/sequences.rs) | Lines, padding, Range, Enumerable, character conversion and scrub |
| [Records](src/suites/records.rs) | Time, Set, Struct, Data and numeric parsing |
| [State](src/suites/state.rs) | Changes to strings, arrays, nested elements and hashes through aliases and copies, frozen objects, blocks, paused array and hash enumerators |
| [Encoding](src/suites/encoding.rs) | Literal deletion, substitution blocks and enumerators, typed and boxed numeric joins, object conversion during joins |
| [Compatibility](src/suites/compatibility.rs) | Signed wide bit masks and indices, Float range bounds, Complex coercion, StringScanner positions after shared string edits, and StringIO positional read buffers |
| [String edges](src/suites/string_edges.rs) | Exact encodings of first and nested join elements, escaping, substitution tails and translation sets, frozen append errors, lazy scrub conversion and validity after copying |
| [Numeric and range boundaries](src/suites/boundaries.rs) | Nullable calls, argument evaluation order, Integer inspection bases, Complex comparisons, signed hexadecimal floats and ASCII range membership |
| [Dispatch](src/suites/dispatch.rs) | Boxed slice lengths, Queue flags and Array counts, IO writer results, RBS-seeded fetch blocks, dynamic Enumerator names, fill lengths and Hash transforms |
| [Arity](src/suites/arity.rs) | Argument order, side effects and exceptions across successive boxed calls. This probe runs without Set because loading Set adds `Set#<<` and changes dispatch. |
| [Chains](src/suites/chains.rs) | Regexp escaping after translation, scrub after escaping or mutation, US-ASCII replacement bytes, pack buffers and mixed Integer/Float clamp bounds |
| [Walks](src/suites/walks.rs) | Stored enumerators over mutable arrays and hashes, indexed walks with offsets, Symbol range membership and closed queues |
| [Language](src/suites/language.rs) | IO writer calls, nullable arguments, short-circuit evaluation, rest assignment, rescue and ensure, and pattern guards |
| [Values](src/suites/values.rs) | Rational and Complex arithmetic, signed division, Integer/Float comparisons, time zone offsets and StringIO byte positions |
| [Limits](src/suites/limits.rs) | When bound comparisons raise, exact Integer endpoints of stored Float ranges, and string conversion during membership tests |
| [Deferred calls](src/suites/deferred.rs) | Hash edits before enumeration, nullable enumerators, delayed argument checks and the arguments exposed by NoMethodError |
| [Generator yields](src/suites/yields.rs) | Empty yields, one Array versus separate arguments, block results, early exit and ensure execution |

## Trace probes

The [trace generator](src/suites/traces.rs) selects an operation, two small signed integers and an index in 0–7. The second integer often equals the first or sits at a boundary. Each Ruby program returns ordered scalar observations such as the result, exception class, mutation through another reference, or the operands evaluated before an error. The programs omit `require "set"` to keep the dispatch paths for boxed calls independent of Set.

| Program | Observations |
| --- | --- |
| [Writes](suites/writes.rb) | Indexed and attribute assignment, short-circuiting, unpacking conversions, capture and overlapping slices |
| [Arguments](suites/arguments.rb) | Missing, nil and false values, keyword forwarding, splat conversion, Proc and lambda arity |
| [Exits](suites/exits.rb) | Nested ensure, retry, rescue selection, loop control, catch and throw |
| [Objects](suites/objects.rb) | Subclass selection, super, aliases, bound calls, copying, freezing and Comparable |
| [Patterns](suites/patterns.rb) | Hash remainder, pinning, deconstruction, truthiness and case evaluation order |
| [Tables](suites/tables.rb) | Hash defaults, identity, rehash after key mutation, merge and in-place filtering |
| [Ordering](suites/ordering.rb) | Sort keys, array dimensions, lazy evaluation, predicate short-circuiting and Time ranges |
| [Numbers](suites/numbers.rb) | Integer and Rational rounding, signed zero, exceptional floats, bounded sequence reads |
| [Strings](suites/strings.rb) | Regexp state, byte and character offsets, byte splices, symbols and Unicode normalization |
| [Expressions](suites/expressions.rb) | Interpolation, Hash spread, defined?, pre- and post-test loops, and for scope |
| [Binding and state](suites/binding_state.rb) | Yield, captured local cells, per-instance state, safe writers and method visibility |
| [Protocols](suites/protocols.rb) | Class values, numeric coercion, user-defined ranges and keys, reductions |
| [Buffers](suites/buffers.rb) | Array concatenation, ASCII conversion, MatchData snapshots, StringIO half-close, find patterns |
| [Scalars](suites/scalars.rb) | Float bit patterns and within-engine laws for seeded random streams |
| [Regressions](suites/regressions.rb) | Optional block arguments, boolean ordering, boxed Enumerator and Range rest arguments, File line limits |

The regression program reads a bounded prefix of its own source. The random probes compare repeatability and range membership within each engine. They never require two engines to generate identical random numbers. The Hash probe rebuilds the index after mutating a key before using it for another lookup.

## Additional observations

The dispatch and language programs open their own source read-only to observe IO positions. `writer_route` records both the value of an assignment or method call and the resulting position or line number. The queue probes only pass integers, which always request a nonblocking read in Ruby. The numeric probes compare packed Float bytes, including the sign of zero. `mixed_bound` and `float_relation` include integers around 2⁵³, where conversion to Float can round the boundary.

`escape_pipeline` records both the translated and escaped strings. `escaped_scan` checks whether escaping the subject affects a later scrub with an invalid replacement. `scrub_origin` passes an Integer as the replacement, so a TypeError reveals when Ruby tried to convert it. The `setbyte` case mutates a freshly decoded string. The `checked_setbyte` case calls `valid_encoding?` before mutation. Both record the resulting bytes even on failure. `pack_target` checks buffer identity, bytes, exact encoding and validity.

`array_future` and `hash_future` compare the values yielded by a stored enumerator with the collection after its block changes or removes the second item. A read-only case leaves that item intact. `hash_insert` tries to add a fresh key and records the exception and final hash. `stored_index` changes the next element from the first yield of a stored `map` or `each` enumerator with a signed index offset.

`lazy_limit` distinguishes a failure during Enumerator construction from one on `first`, `next` or `size`. `stored_bound` checks the same range through `end`, `last`, `cover?`, `max` and `clamp`, including offsets on either side of 2⁵³. `range_convert` counts conversions as well as checking membership.

`yield_shape` mixes two steps in one generator. It passes the result through the normal output encoder, so an internal marker that accidentally unpacks an Array a second time changes the reply. `yield_reply` checks the return value and cleanup log. `deferred_hash` mutates the source between construction and consumption. `boxed_walk` observes both a block walk and the external cursor, or the point where an invalid argument raises. `transform_arity` records evaluation order, exception details and the receiver after the call.

The `scrub_boxed` family reads a String from a mixed Array so the compiler has to check its type at runtime. It compares the invalid byte sequences passed to the block, the result bytes, encoding and validity, and the exception class. Calls use a block alone, a block with `nil`, or a block with a replacement argument. The separate `str_scrub_conv` family also exercises blockless calls.

The encoding suite records bytes, exact encoding names and validity. It runs in its own Ruby program so that its conversion methods do not change dispatch in the other probes.

- `slice_literal` observes both the removed value and the receiver, including after an encoding error. The generator deliberately includes incompatible keys that match only part of a multibyte character. The report separates byte hits, misses and empty keys.
- `sub_encoding` varies the subject and replacement encodings across `sub`, `gsub`, indexed walks and stored enumerators. It includes empty patterns and zero-width lookaheads.
- `join_numeric` sends integer and float arrays to direct and shared call sites, including cases where the separator is unused.
- `join_coercion` varies the position of an object in an array and records successful calls to `to_str`, `to_ary` and `to_s` in order. It also checks the exception class for invalid conversions.

Each stateful draw starts with fresh objects. The trace includes each step's return value or exception class and the observed object state. The `array_walk` and `hash_walk` families interleave external cursor operations with blocks that change later elements, delete entries, or attempt an insertion. The `hash_cursor` family also copies the enumerator between steps. `hash_indexed` compares inline and stored `each_with_index` enumerators with `each.with_index`, indexed keys and values. Blocks change later entries while an external cursor may be paused. A string snapshot reads bytes and encoding without calling `valid_encoding?`, which can affect later replacement checks.

The [standalone examples](examples/) also exercise concrete receiver types. Spinel can choose different code paths when a receiver flows through a general probe. These small programs stay useful as upstream behavior changes.

## Reproduce a finding

The runner prints a new directory under `reports/`. Its `report.json` lists both versions, the base seed, effective seeds, draw counts, unique requests and representative differences with both replies. Use the **base seed** with the same checkout, lockfile and case count to repeat a survey. Review suites use the base seed directly so paired programs draw identical values. Other suites add their original index to the base seed. A seed is specific to the generator implementation. To compare different versions, replay the saved inputs. Each family uses a fresh pair of processes. Requests are sent in bounded batches and replies are compared in order.

For a saved example, use the corresponding suite and request file from that directory. For example, if the report lists `hash_cursor-1.txt`, run the following there.

```sh
export TZ=UTC RUBYOPT=-EUTF-8 LC_ALL=C.UTF-8
if [ "$(uname)" = Darwin ]; then export LC_ALL=en_US.UTF-8; fi
ruby --enable-frozen-string-literal state.rb < hash_cursor-1.txt
spinel state.rb -o ./state-replay
./state-replay < hash_cursor-1.txt
spinel diff hash_cursor-1.rb
```

The runner keeps the shortest observed request per operation. It separates limit reads by type and reader, transform calls by receiver and argument count, stored walks by edit, and generator steps by yield shape. Text probes retain up to 16 operations or patterns per family in discovery order. Formatting probes group by operator and format string. `format_encoding` also separates format encodings and integer ranges for `%c`. Numeric probes separate CRuby integer results outside the signed 64-bit range. Stateful probes group requests by initial state and first differing operation. For stateful cases it also deletes steps while preserving that operation as the first disagreement and emits a standalone Ruby candidate. Check the standalone program independently before reporting a compiler bug. Removing dispatch can change type inference.

The shared request loop returns `error:NotImplementedError` for unsupported operations and keeps reading. The `unsupported` count is the subset of mismatches with this candidate reply. An early worker exit still fails the run.

Draws can repeat. Several differences can have one cause, and [Spinel documents intentional differences](https://github.com/matz/spinel/blob/master/docs/limitations.md), including integer overflow policy and encoding support. Without `EXACT_ENCODING=1`, the direct runner groups US-ASCII results with UTF-8 in typed-value probes. Text probes, `format_encoding` and `join_encoding` retain the exact encoding label. `format_encoding` compares bytes and validity for `sprintf` and String#% with US-ASCII, UTF-8 and binary formats. `join_encoding` checks bytes, encoding and validity for mixed and nested arrays, including empty strings and invalid US-ASCII bytes. The original `literal` probe combines deletion and substitution. Use `slice_literal` to isolate deletion and include NUL in the needle as well as the receiver.

## Automation

[GitHub Actions](https://github.com/bobishh/spinel-properties/actions/workflows/compare.yml) builds Spinel master on pushes to main, pull requests, Monday mornings at 04:23 UTC and manual runs. The job summary records the Spinel revision and per-family counts. Download the `comparison` artifact for the probes, saved inputs, standalone candidates and reports. Scheduled runs vary the base seed with the run number. Use the manual form to specify a seed and case count.

## Follow-up operations

The postpack suite checks scrub, strip, join and regexp matching on a reused buffer, including encoding names. It also checks exception precedence for frozen strings with explicit US-ASCII tags. The feedback and hash_guard suites observe generator replies and Hash subclass dispatch. Run these in isolation with the following command.

~~~sh
target/release/spinel-properties entry_reply transform_override packed_scrub packed_strip packed_join packed_match frozen_tags
~~~

## Additional state and dispatch cases

The 13 new families share the same line protocol as the earlier surveys. Compare the logs of visits and user method calls, exception metadata, and the state of the receiver after each operation. Hash-key checks compare equality relations in a single process because hash values vary between processes. The safe_keys family is separate so a compiler failure cannot hide results from other Hash cases.

~~~sh
CASES=1000 SEED=20270102 target/release/spinel-properties hash_windows generator_exit indexed_unpack hash_count_item safe_bang_keys mapping_fetch mapping_steps transform_keywords safe_keys packed_key mutable_tags ascii_codepoint complex_walk
~~~

Set FLUXPINEL to run the same command with the interpreter. Inspect workerError and buildErrors before comparing the number of completed requests.
