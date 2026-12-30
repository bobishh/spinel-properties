#!/usr/bin/env bash
set -eu
root="${REPORTS:-reports}"
mkdir -p "$root"
dir=$(mktemp -d "$root/examples-XXXXXX")
status=0
for file in examples/*.rb; do
  report="$dir/$(basename "$file" .rb).txt"
  echo "$file"
  if "${SPINEL:-spinel}" diff "$file" --emit-issue "$report"; then
    continue
  else
    rc=$?
    if [[ "$rc" != 1 ]] || ! grep -Eq '^spinel diff: (output|exception)-diff$' "$report"; then
      echo "Failed to compare $file" >&2
      exit 2
    fi
    if [[ "${STRICT:-0}" == 1 ]]; then status=1; fi
  fi
done
exit "$status"
