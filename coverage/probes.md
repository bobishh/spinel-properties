# Isolated API probes

The [programs](../probes/) run once per engine. Each exercises a small Ruby API or a library load. The method names in a program's `# targets:` header are selection metadata. An exception can stop execution before any of these calls. Use the [worker trace](trace.md) for measured Hegel coverage.

## Select a program

Run from the repository root. The list command needs only Ruby. It prints the program name followed by the declared methods, separated by tabs. A filter can be an exact name, directory prefix or method name. Multiple filters select their union.

```sh
ruby coverage/probes.rb --list 'Array#collect'
ruby coverage/probes.rb --list core/array
ruby coverage/probes.rb --list load
```

## Compare engines

Use CRuby matching the target in `fluxpinel --version`. Build both Spinel executables from the same checkout. After building Spinel, run `make libs` and then `make` in its `fluxpinel` directory. This includes Prism, IRB, Reline, RDoc and DidYouMean in the library search path. An incomplete build can report load errors for these libraries and their dependents. Install GNU `timeout` on PATH. The launcher disables networking using `sandbox-exec` on macOS or `unshare` on Linux. The Linux host must allow unprivileged user and network namespaces. A setup failure stops the run.

```sh
cargo build --release --locked
AOT=/path/to/spinel/bin/spinel \
FLUXPINEL=/path/to/spinel/fluxpinel/build/fluxpinel \
ruby coverage/probes.rb 'Array#collect' load/socket
```

Omit filters for the full corpus. Set `JOBS` for bounded parallel execution (default 1). Each process gets a separate empty working directory, temporary directory, home directory, closed stdin and a small environment. Some probes create temporary files, exercise local IPC or change process settings. Run trusted probes only. The launcher does not isolate filesystem reads or provide a virtual machine.

CRuby uses frozen string literals. The `ruby_box` programs set `RUBY_BOX=1`. AOT compiles each program with `--int-overflow=promote -O 0`. Time limits are 180 seconds to compile and 20 seconds to run per engine. Program output can vary with installed gems, platform and compiler options.

## Interpret results

Each invocation creates an `api-*` directory in `REPORTS` (default `reports`). See `versions.txt` for the toolchain, `results.jsonl` for one row per program and the matching subdirectory for each process's stdout and stderr. The row includes the source SHA-256. Compilation and execution have distinct statuses.

- `ok` requires exit zero and byte-identical stdout for a comparison. The reporter records stderr equality separately.
- `diff` means both programs exited normally and printed different bytes.
- `exitN` records a nonzero exit. GNU timeout normally uses 124 for a timeout. An empty CRuby response is an error. The runner omits downstream results when CRuby fails or AOT cannot compile.
- The command exits 0 for a clean comparison, 1 for differences and 2 for errors. A failing program is a starting point for reduction. Several programs may expose the same cause.
