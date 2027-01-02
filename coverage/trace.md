# CRuby call coverage

Use the exact CRuby release shown by `fluxpinel --version` (4.0.10 for this revision). Keep the installation and gems on `PATH` consistent with the [survey](../README.md#run). Run from the runner directory. Set `OUT` to a fresh output directory. Match the survey's seed, case count and [encoding mode](exact.md).

```sh
ruby coverage/test_trace.rb
OUT=$(mktemp -d)
EXACT_ENCODING=1 SEED=20270102 CASES=1000 target/release/spinel-properties --export "$OUT/export" 64 --all
ruby coverage/trace.rb --inventory > "$OUT/inventory.txt"
ruby coverage/scan.rb "$OUT/export" "$OUT/trace.json"
ruby coverage/report.rb "$OUT/trace.json" "$OUT"
```

The export takes up to 64 distinct requests per family in generation order. The scanner runs each family twice. Its separate tracing process disables CRuby instruction specialization so calls such as literal-format `Array#pack` emit events. It rejects failed exits, incomplete replies, count errors and byte differences against normal CRuby. The survey and its strict results stay independent.

The inventory contains public methods defined directly on the selected owners and their singleton classes. The tracer attributes Ruby and C events to the calling frame, preserves aliases and separates descendant library calls. It excludes startup, framing, shared codecs and printing. Filtering inline field conversions and dispatch in legacy workers uses receiver identity and source patterns. Review these filters when changing the workers.

- `pairs.tsv` joins declarations from `cases/{old,new}.tsv` and calls by family and inventory method. An `observed` pair needs a worker call in that family. For inherited targets the recorded receiver must also match, otherwise the pair is `ambiguous`. A declared pair with only descendant events is `nested_only`. Other missing evidence is `unobserved`. Undeclared worker calls are `incidental`, descendant-only calls are `nested`.
- `methods.tsv` includes every inventory method. `observed_targets` counts only matching pairs. `observed_in` also includes incidental worker calls. `outside.tsv` preserves language features and declarations outside the inventory. `catalog.json` includes these tables and totals for the traced families.
- A worker call can serve setup, logging or multiple purposes within a probe. Matching proves dispatch only. Failed calls may emit events, VM operations can omit them, and some checks run solely in setup or normalization. Neither a missing event nor a hit establishes runtime compatibility.
