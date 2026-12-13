#!/usr/bin/env bash
# Print the item keys of a Course's rejected.md that are still suppressed (research R9):
# every row for the key names a file that still exists with the same last change, or an
# External Source URL (suppressed until the row is deleted).
# Usage: rejected-check.sh <course> [--json]
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

json=0 arg=""
for a in "$@"; do
  case $a in
    --json) json=1 ;;
    -*) die 2 "unknown flag: $a" ;;
    *) [ -z "$arg" ] || die 2 "usage: rejected-check.sh <course> [--json]"; arg=$a ;;
  esac
done
[ -n "$arg" ] || die 2 "usage: rejected-check.sh <course> [--json]"
course=$(resolve_course "$arg")
file="$SOURCES/$course/rejected.md"

rows() { # key<TAB>source<TAB>last_change<TAB>url(0|1)
  [ -f "$file" ] || return 0
  awk '
    function trim(s) { gsub(/^[ \t]+|[ \t]+$/, "", s); return s }
    /^\|/ && !/^\|[ \t]*:?-/ {
      line = $0; gsub(/\\\|/, "\001", line)
      n = split(line, f, "|")
      if (n < 6) next
      el = trim(f[3]); src = trim(f[4]); lc = trim(f[5])
      if (!match(el, /^`[^`]+`/)) next
      key = substr(el, 2, RLENGTH - 2)
      url = 1
      if (src ~ /^`.*`$/) { src = substr(src, 2, length(src) - 2); url = 0 }
      gsub(/\001/, "|", src)
      printf "%s\t%s\t%s\t%d\n", key, src, lc, url
    }' "$file"
}

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
rows | while IFS=$'\t' read -r key src lc url; do
  ok=0
  if [ "$url" = 1 ]; then
    ok=1
  else
    f="$SOURCES/$course/$src"
    if [ -f "$f" ] && [ "$(file_last_change "$f")" = "$lc" ]; then ok=1; fi
  fi
  printf '%s\t%s\t%s\t%d\n' "$key" "$src" "$lc" "$ok"
done >"$tmp"

suppressed=$(awk -F'\t' '{ seen[$1] = 1; if ($4 == 0) bad[$1] = 1 } END { for (k in seen) if (!bad[k]) print k }' "$tmp" | LC_ALL=C sort)

if [ "$json" -eq 1 ]; then
  jq -Rn --arg keys "$suppressed" '
    ($keys | split("\n") | map(select(length > 0))) as $k
    | reduce (inputs | split("\t") | select(.[0] as $x | $k | any(.[]; . == $x))) as $r
        ({}; .[$r[0]] += [{source: $r[1], last_change: $r[2]}])' <"$tmp"
else
  [ -z "$suppressed" ] || printf '%s\n' "$suppressed"
fi
