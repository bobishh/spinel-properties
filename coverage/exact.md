# Exact string encodings

Set `EXACT_ENCODING=1` on the runner to preserve the original encoding name in
each typed string result, including nested strings. The default and
`EXACT_ENCODING=0` keep the original US-ASCII to UTF-8 mapping. Programs with
their own encoders keep their existing observations. The runner writes the
chosen behavior into both surveyed and exported Ruby programs, so replay needs
no environment switch.

```sh
EXACT_ENCODING=0 CASES=1000 SEED=20270102 target/release/spinel-properties float_format
EXACT_ENCODING=1 CASES=1000 SEED=20270102 target/release/spinel-properties float_format
EXACT_ENCODING=1 CASES=1000 SEED=20270102 target/release/spinel-properties --export exact-sample 64 float_format
```

Use the same seed and case count to compare modes. The independent `STRICT=1`
switch makes differences exit with status 1. Worker and build errors still
exit with status 2.

The report records `exactEncoding` for the run. Each family records `unique`
for distinct requests and `uniqueReplies` for distinct full CRuby reply lines
among completed draws. Both matching and differing replies count, including
Ruby exception replies. Incomplete pairs and reduction attempts do not count.
Several inputs can produce the same observation. These counts measure input
and response diversity, not branch coverage.
