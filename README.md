# spinel-properties

Compare Ruby programs on [Spinel](https://github.com/matz/spinel) AOT, Fluxpinel and the CRuby release that Fluxpinel targets. The Rust runner uses [Hegel](https://docs.rs/hegeltest/) to generate inputs. Each engine runs the same Ruby source and receives the same requests. Separate API probes run in fresh processes to check library loading, startup state and individual methods.

## Coverage

The [original](cases/old.tsv) and [additional](cases/new.tsv) case lists describe all **582 families in 112 suites**. Each row names the suite, family, target operations and expected observations. The [Ruby workers](suites/) and [input generators](src/suites/) define the executable cases.

| Area | Cases |
| --- | --- |
| Strings and encodings | Invalid byte sequences, Unicode folds, regexp captures, zero-width matches, replacement order, formatting, packing and scanning |
| Collections and iteration | Mutation during traversal, aliasing, stored enumerators, lazy evaluation, generator cleanup, hash defaults, ranges and sets |
| Numbers and time | Overflow, mixed comparisons near 2⁵³, signed zero, division, coercion, rationals, complex numbers, calendars and UTC offsets |
| Language and objects | Argument forwarding, blocks, patterns, closures, constants, method dispatch, exceptions, frozen objects and control flow |
| State and I/O | Fibers, queues, partial reads, stream offsets, path operations, random streams and JSON values |

The [standalone corpus](probes/) contains **1,247 method programs** and **112 library load checks**. A second set of **170 restricted programs** adds the following cases.

| Programs | Area | Examples |
| ---: | --- | --- |
| 6 | [Core](probes/restricted/core/) | Directory descriptors, process-local settings, waiters, exit handlers and a console at EOF |
| 11 | [Startup](probes/restricted/startup/) | ARGF, ENV, gem activation, require hooks and warnings |
| 49 | [Additional imports](probes/restricted/imports/) | Prism, RDoc Markdown, SyntaxSuggest, REXML, Psych, JSON extensions, BigDecimal and OptionParser |
| 41 | [OpenSSL](probes/restricted/openssl/) | Encoding, certificates, signatures, ciphers and a TLS handshake over a local UNIX socket pair |
| 63 | [Library behavior](probes/restricted/stdlib/) | RubyGems, Bundler, debugger commands, IRB, type analysis, mail protocols and closed sockets |

The two method sets declare 21,805 and 3,855 distinct targets. They share 133, giving **25,527 distinct declarations**. A target names a selectable test. A load error or early exception can stop the program before it reaches that method. Some tests use in-memory transports, command recorders or simulated failures.

## Results

Measured on Apple silicon with [Spinel b700c9d43](https://github.com/matz/spinel/commit/b700c9d43ee874434981cb761226416fd4a9c5b1) and CRuby 4.0.10. Both engines used integer promotion. The Hegel run used exact string encodings, seed 20270102 and 1,000 draws per family.

| Engine | Families run | Replies compared | Same | Different | Of which unsupported | Failed builds |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| AOT | 579 | 579,000 | 523,267 | 55,733 | 0 | 3 |
| Fluxpinel | 582 | 582,000 | 504,317 | 77,683 | 3,799 | 0 |

AOT could not compile the suites for `capture_slice`, `compare_limit` and `comparison_error`. Those 3,000 draws are excluded. Neither run had worker errors. The unsupported column counts differing replies of `error:NotImplementedError`. Draws can repeat and several differences can share one cause.

The standalone comparison counts **programs**. All 1,529 produced a nonempty CRuby reference. A match requires a successful exit and byte-identical stdout. The runner records stderr separately.

| Set | Engine | Same | Different stdout | Nonzero exit | Failed build |
| --- | --- | ---: | ---: | ---: | ---: |
| 1,247 method programs | AOT | 315 | 15 | 761 | 156 |
| | Fluxpinel | 621 | 35 | 591 | — |
| 112 load checks | AOT | 76 | 0 | 36 | 0 |
| | Fluxpinel | 93 | 0 | 19 | — |
| 170 restricted programs | AOT | 16 | 1 | 106 | 47 |
| | Fluxpinel | 46 | 5 | 119 | — |

### Method coverage

A separate CRuby trace sampled up to 64 distinct requests per family. Across 36,741 requests it observed 804 of 816 targeted methods on the selected owners. Of 1,468 declared family–method pairs, 1,439 had a matching call. The other 29 had no matching call in the sample.

The broader inventory combined core, default startup, ARGF and ENV, RubyGems, selected libraries and optional imports. It contained **26,452 distinct public method names qualified by owner and call type**, including 2,220 core methods. CRuby recorded 26,370 on macOS. An isolated ARM64 Linux guest supplied the remaining 82. This includes calls that raised exceptions, calls through wrappers and platform-specific behavior. The inventory covers selected imports. Another 1,387 candidate file paths, including build tools and internal implementation files, were not evaluated as independent imports.

The guest also ran 144 small programs covering process control, synthetic user and group records, terminals, socket metadata, ObjectSpace, Fiddle and logging. AOT matched 70 and differed on 6. Fluxpinel matched 61 and differed on 5. The remaining 68 and 78 respectively could not complete a comparison. Guest runs overlap the macOS inventory and require separate VM infrastructure. The repository commands below run the Hegel and standalone sets only.

## Run both engines

Use stable Rust and a [built Spinel checkout](https://github.com/matz/spinel#building). Build the Fluxpinel libraries with `make libs` followed by `make` in Spinel’s `fluxpinel/` directory. Use absolute paths to binaries from the same revision. Put the exact CRuby release printed by `fluxpinel --version` on `PATH`.

```sh
export RUBY="$(command -v ruby)"
export AOT=/path/to/spinel/bin/spinel
export FLUXPINEL=/path/to/spinel/fluxpinel/build/fluxpinel
./replay.sh
```

[replay.sh](replay.sh) checks versions, builds the runner and runs both engines even if AOT fails. With no arguments it selects all 582 families. Pass family names to narrow the run, for example `./replay.sh array_walk hash_walk`. Use `./replay.sh --review` for 24 focused regression families.

The replay defaults to `SEED=20270102 CASES=1000 EXACT_ENCODING=1 STRICT=1`. Its [AOT wrapper](promote.sh) passes `--int-overflow=promote`. Use a Fluxpinel build with the same mode. Setting `EXACT_ENCODING=0` folds US-ASCII into UTF-8 for typed string comparisons. Workers with custom encoders keep their own rules.

- Exit 0 means the run completed without a strict failure. Set `STRICT=0` to keep sampling and record differences without failing on them.
- Exit 1 means strict mode found different replies.
- Exit 2 means a build, worker or setup failed. Check `buildErrors` and `workerError` before comparing totals.

### Reproduce a difference

Look under `.work/replays/{aot,flux}/run-*` or set `REPORTS`. Each `report.json` records versions, seeds, completed draws, distinct inputs, distinct CRuby replies and example differences. Use the original base seed, source revision, lockfile and case count to replay generation. For a saved input, run the recorded suite directly from its run directory.

```sh
export TZ=UTC RUBYOPT=-EUTF-8 LC_ALL=C.UTF-8
if [ "$(uname)" = Darwin ]; then export LC_ALL=en_US.UTF-8; fi
"$RUBY" --enable-frozen-string-literal collections.rb < join_encoding-1.txt
"$FLUXPINEL" collections.rb < join_encoding-1.txt
"$AOT" --int-overflow=promote collections.rb -o ./collections-replay
./collections-replay < join_encoding-1.txt
```

In the measured run, this input produced an empty string tagged `ASCII-8BIT` on CRuby and `UTF-8` on both Spinel engines. Use the filenames saved for your case. Stateful families also save reduced Ruby examples. Check the reduced program independently because removing surrounding code can change type inference. The [examples](examples/) directory has 32 standalone programs for `spinel diff`. Review [Spinel’s documented limitations](https://github.com/matz/spinel/blob/master/docs/limitations.md) before filing issues.

## Run standalone probes

Install GNU `timeout`. The default set uses `sandbox-exec` on macOS or `unshare` with user and network namespaces on Linux. The restricted set requires macOS and blocks child processes and file writes outside each worker’s temporary directory, except for `/dev/null`. Each program gets a temporary home, working directory, cache, closed stdin and a network restriction. The compiler runs separately. Use only trusted sources, since filesystem reads are still possible.

```sh
cargo build --release --locked
ruby coverage/probes.rb --list 'Array#collect'
ruby coverage/probes.rb 'Array#collect' load/socket
ruby coverage/probes.rb --restricted --list 'Prism::Visitor#visit_if_node'
ruby coverage/probes.rb --restricted restricted/startup
```

Omit filters to run a whole set. Set `JOBS` to control parallelism. Set `CPATH` and `LIBRARY_PATH` for the compiler if native dependencies are outside its search paths. For restricted programs, `GEM_PATH` defaults to the selected Ruby installation’s gem directory. Startup probes use an empty gem directory. The runner enables frozen string literals on CRuby. ARGF and ENV probes also disable optional startup features with `--disable-all`. The AOT flags are `--int-overflow=promote -O 0`. Runtime limits are 20 seconds per process and 180 seconds for fresh DH parameters. Compilation has a 180-second limit.

Each `api-*` directory under `REPORTS` (default `reports/`) contains versions, `results.jsonl` and per-program stdout and stderr. A failed CRuby run invalidates that comparison. A failed build skips AOT execution. For Prism visitors the runner expands [151 node fixtures](cases/prism.tsv) into direct Ruby calls and saves the generated source alongside the result.

## Trace Hegel calls

Run from the repository root with the same interpreter and build settings as above. The direct runner defaults to 580 families, normalized encodings and non-strict comparison. It uses Fluxpinel when `FLUXPINEL` is set. Otherwise it invokes `SPINEL` or `spinel` with the compiler’s own overflow default.

```sh
runner="${CARGO_TARGET_DIR:-target}/release/spinel-properties"
"$runner" --list
out=$(mktemp -d)
EXACT_ENCODING=1 SEED=20270102 CASES=1000 "$runner" --export "$out/export" 64 --all
ruby coverage/scan.rb "$out/export" "$out/trace.json"
ruby coverage/report.rb "$out/trace.json" "$out"
```

The scanner disables instruction specialization in the trace process and checks each reply against ordinary CRuby execution. It records Ruby and C calls, aliases and receivers. Inspect `pairs.tsv` for family-level evidence, `methods.tsv` for the selected owners and `outside.tsv` for other declarations and language features. Incidental and nested calls stay separate from confirmed targets.

## Tests and CI

Run `cargo test --release --locked`, `ruby coverage/test_trace.rb` and `ruby coverage/test_probes.rb`. The [CI workflow](.github/workflows/compare.yml) builds Spinel master, runs examples and executes the default direct AOT survey on pushes to main, pull requests, manual runs and Mondays. Its `comparison` artifact contains saved examples and results. Use the paired replay for a comparison with Fluxpinel.
