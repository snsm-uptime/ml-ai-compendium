#!/usr/bin/env bash
# Sync a Course's Source History and Source Index with its Source Material. Run last.
# Usage: sources-sync.sh <course> <run-time> [--index-only]
#   <run-time> is YYYY-MM-DDTHH:MM-06:00. With an empty diff, touches nothing.
#   Writes the Source Index as index.csv and removes a legacy index.md.
#   --index-only rewrites index.csv from the file system, removes a legacy index.md,
#   and never touches history.md. An unchanged index.csv is left as it is.
set -euo pipefail

# shellcheck source=scripts/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

usage="usage: sources-sync.sh <course> <run-time> [--index-only]"
index_only=0 args=()
for a in "$@"; do
  case $a in
    --index-only) index_only=1 ;;
    -*) die 2 "unknown flag: $a" ;;
    *) args+=("$a") ;;
  esac
done
[ "${#args[@]}" -eq 2 ] || die 2 "$usage"
course=$(resolve_course "${args[0]}")
run_time=${args[1]}
[[ $run_time =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}-06:00$ ]] ||
  die 2 "run time must be YYYY-MM-DDTHH:MM-06:00: $run_time"

dir="$SOURCES/$course"

# write_index: index.csv with the header path,extension,size,last_change, then one
# row per list_files line. Only the path is quoted, and only when it holds `,`, `"`
# or leading or trailing whitespace; inner `"` are doubled.
write_index() {
  local csv tmp
  csv=$(
    printf 'path,extension,size,last_change\n'
    list_files "$course" | awk -F'\t' -v OFS=, '
      {
        p = $1
        if (p ~ /[,"]/ || p ~ /^[[:space:]]/ || p ~ /[[:space:]]$/) { gsub(/"/, "\"\"", p); p = "\"" p "\"" }
        print p, $2, $3, $4
      }'
  )
  # Leave an unchanged index.csv (and its folder) untouched.
  if ! printf '%s\n' "$csv" | cmp -s - "$dir/index.csv"; then
    tmp=$(mktemp "$dir/.index.XXXXXX")
    printf '%s\n' "$csv" >"$tmp"
    mv "$tmp" "$dir/index.csv"
  fi
  rm -f "$dir/index.md"
}

if [ "$index_only" -eq 1 ]; then
  write_index
  exit 0
fi

bullets=$("$SCRIPTS_DIR/sources-diff.sh" "$course")
[ -n "$bullets" ] || exit 0

history="$dir/history.md"
[ -f "$history" ] || printf '# Source History: %s\n' "$course" >"$history"
printf '\n## %s\n\n%s\n' "$run_time" "$bullets" >>"$history"
write_index
