# spinel-properties

Compare the same Ruby program under [Spinel](https://github.com/matz/spinel) and CRuby 4.0. [Hegel](https://docs.rs/hegeltest/) generates inputs outside the compiler. Each suite compiles once, then two long-lived processes answer the same requests. The runner records disagreements and keeps sampling.

## Run

Use stable Rust, CRuby 4.0.x and a [built Spinel checkout](https://github.com/matz/spinel#building) on your PATH. CI uses CRuby 4.0.6. The runner links the official Hegel Rust crate. The Ruby probes have no dependency on Hegel.

~~~sh
cargo test --release --locked
cargo build --release --locked
target/release/spinel-properties --list
CASES=1000 SEED=20608 target/release/spinel-properties
bash examples.sh
~~~

The default run compares 58 families. Use `--list` to list all 71 names and `--all` to include the compiler regression suites. Some Spinel revisions emit invalid C for Complex comparisons or boxed arguments. The runner treats a failed build as an error, so the default survey leaves the two affected programs out. Selecting any family by name compiles its entire suite.

Pass family names to narrow the run. Set `SPINEL` to a specific compiler executable, `RUBY` to the reference interpreter for the survey, or `REPORTS` to an output directory. The standalone examples use `spinel diff` and the Ruby on PATH. Each invocation writes fresh reports under `examples-*` in the output directory.

```sh
target/release/spinel-properties clusters literal binary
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
STRICT=1 target/release/spinel-properties array_state
spinel diff examples/frozen_append.rb
```

The default survey collects differences as data. Use `STRICT=1` to exit with status 1 on any difference. Build failures and worker errors exit with status 2 in either mode. Each worker must return exactly one reply per request. After the last comparison or reduction, the runner closes both input streams and allows ten seconds for both workers to close stdout and exit successfully. Missing or extra replies, timeouts and failed exits appear in `workerError`. A shutdown error has an empty `input` because it applies to the whole family.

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
| [Dispatch](src/suites/dispatch.rs) | Boxed slice lengths, Queue flags and Array counts, IO writer results, RBS-seeded fetch blocks, dynamic Enumerator names, fill lengths, Hash transforms and arity failures |

The dispatch program opens its own source read-only to observe IO positions. The queue probe only passes integers, which always request a nonblocking read in Ruby. The numeric probes compare packed Float bytes, including the sign of zero. The string probes observe exact encoding and validity even when the bytes agree. Copy and scrub checks defer validation until after the operation unless the input requests a prior check.

The `scrub_boxed` family reads a String from a mixed Array so the compiler has to check its type at runtime. It compares the invalid byte sequences passed to the block, the result bytes, encoding and validity, and the exception class. Calls use a block alone, a block with `nil`, or a block with a replacement argument. The separate `str_scrub_conv` family also exercises blockless calls.

The encoding suite records bytes, exact encoding names and validity. It runs in its own Ruby program so that its conversion methods do not change dispatch in the other probes.

- `slice_literal` observes both the removed value and the receiver, including after an encoding error. The generator deliberately includes incompatible keys that match only part of a multibyte character. The report separates byte hits, misses and empty keys.
- `sub_encoding` varies the subject and replacement encodings across `sub`, `gsub`, indexed walks and stored enumerators. It includes empty patterns and zero-width lookaheads.
- `join_numeric` sends integer and float arrays to direct and shared call sites, including cases where the separator is unused.
- `join_coercion` varies the position of an object in an array and records successful calls to `to_str`, `to_ary` and `to_s` in order. It also checks the exception class for invalid conversions.

Each stateful draw starts with fresh objects. The trace includes each step's return value or exception class and the observed object state. The `array_walk` and `hash_walk` families interleave external cursor operations with blocks that change later elements, delete entries, or attempt an insertion. The `hash_cursor` family also copies the enumerator between steps. `hash_indexed` compares inline and stored `each_with_index` enumerators with `each.with_index`, indexed keys and values. Blocks change later entries while an external cursor may be paused. A string snapshot reads bytes and encoding without calling `valid_encoding?`, which can affect later replacement checks.

The [standalone examples](examples/) also exercise concrete receiver types. Spinel can choose different code paths when a receiver flows through a general probe. These small programs stay useful as upstream behavior changes.

## Reproduce a finding

The runner prints a new directory under `reports/`. Its `report.json` lists both versions, the base seed, effective seeds, draw counts, unique requests and representative differences with both replies. Use the **base seed** with the same checkout, lockfile and case count to repeat a survey. Each suite adds its index to the base seed. A seed is specific to the generator implementation. To compare different versions, replay the saved inputs. Each family uses a fresh pair of processes. Requests are sent in bounded batches and replies are compared in order.

For a saved example, use the corresponding suite and request file from that directory. For example, if the report lists `hash_cursor-1.txt`, run the following there.

```sh
export TZ=UTC RUBYOPT=-EUTF-8 LC_ALL=C.UTF-8
if [ "$(uname)" = Darwin ]; then export LC_ALL=en_US.UTF-8; fi
ruby --enable-frozen-string-literal state.rb < hash_cursor-1.txt
spinel state.rb -o ./state-replay
./state-replay < hash_cursor-1.txt
spinel diff hash_cursor-1.rb
```

The runner keeps the shortest observed request per operation. Text probes retain up to 16 operations or patterns per family in discovery order. Formatting probes group by operator and format string. `format_encoding` also separates format encodings and integer ranges for `%c`. Numeric probes separate CRuby integer results outside the signed 64-bit range. Stateful probes group requests by initial state and first differing operation. For stateful cases it also deletes steps while preserving that operation as the first disagreement and emits a standalone Ruby candidate. Check the standalone program independently before reporting a compiler bug. Removing dispatch can change type inference.

Draws can repeat. Several differences can have one cause, and [Spinel documents intentional differences](https://github.com/matz/spinel/blob/master/docs/limitations.md), including integer overflow policy and encoding support. The typed-value probes group US-ASCII results with UTF-8. Text probes, `format_encoding` and `join_encoding` retain the exact encoding label. `format_encoding` compares bytes and validity for `sprintf` and String#% with US-ASCII, UTF-8 and binary formats. `join_encoding` checks bytes, encoding and validity for mixed and nested arrays, including empty strings and invalid US-ASCII bytes. The original `literal` probe combines deletion and substitution. Use `slice_literal` to isolate deletion and include NUL in the needle as well as the receiver.

## Automation

[GitHub Actions](https://github.com/bobishh/spinel-properties/actions/workflows/compare.yml) builds Spinel master on pushes to main, pull requests, Monday mornings at 04:23 UTC and manual runs. The job summary records the Spinel revision and per-family counts. Download the `comparison` artifact for the probes, saved inputs, standalone candidates and reports. Scheduled runs vary the base seed with the run number. Use the manual form to specify a seed and case count.
