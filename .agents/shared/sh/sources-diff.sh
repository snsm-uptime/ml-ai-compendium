#!/usr/bin/env bash
# Print a Course's Changes (Source Material vs Source Index) in Source History bullet
# format, ordered removed, renamed, updated, added; each sorted by path.
# Usage: sources-diff.sh <course> [--json]. Writes nothing.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

json=0 arg=""
for a in "$@"; do
  case $a in
    --json) json=1 ;;
    -*) die 2 "unknown flag: $a" ;;
    *) [ -z "$arg" ] || die 2 "usage: sources-diff.sh <course> [--json]"; arg=$a ;;
  esac
done
[ -n "$arg" ] || die 2 "usage: sources-diff.sh <course> [--json]"
course=$(resolve_course "$arg")

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
read_index "$course" >"$tmp/index"
list_files "$course" >"$tmp/current"

# Records: order<TAB>kind<TAB>path<TAB>from<TAB>extension<TAB>size<TAB>last_change
awk -F'\t' -v OFS='\t' '
  FILENAME == ARGV[1] { old[$1] = $0; next }
  { cur[$1] = $0 }
  END {
    for (p in cur) {
      split(cur[p], c, "\t")
      if (p in old) {
        split(old[p], o, "\t")
        if (o[3] != c[3] || o[4] != c[4]) print 3, "updated", p, "", c[2], c[3], c[4]
      } else { key = c[3] SUBSEP c[4]; nnew[key]++; newp[key] = p }
    }
    for (p in old) if (!(p in cur)) { split(old[p], o, "\t"); key = o[3] SUBSEP o[4]; ngone[key]++; gonep[key] = p }
    for (p in cur) {
      if (p in old) continue
      split(cur[p], c, "\t"); key = c[3] SUBSEP c[4]
      if (nnew[key] == 1 && ngone[key] == 1) print 2, "renamed", p, gonep[key], c[2], c[3], c[4]
      else print 4, "added", p, "", c[2], c[3], c[4]
    }
    for (p in old) {
      if (p in cur) continue
      split(old[p], o, "\t"); key = o[3] SUBSEP o[4]
      if (!(nnew[key] == 1 && ngone[key] == 1)) print 1, "removed", p, "", o[2], o[3], o[4]
    }
  }' "$tmp/index" "$tmp/current" | LC_ALL=C sort -t$'\t' -k1,1n -k3,3 >"$tmp/changes"

if [ "$json" -eq 1 ]; then
  jq -Rn '[inputs | split("\t") | {kind: .[1], path: .[2]}
           + (if .[1] == "renamed" then {from: .[3]} else {} end)
           + {extension: .[4], size: (.[5] | tonumber), last_change: .[6]}]' <"$tmp/changes"
else
  awk -F'\t' '{ if ($2 == "renamed") printf "- renamed `%s` → `%s`\n", $4, $3; else printf "- %s `%s`\n", $2, $3 }' "$tmp/changes"
fi
