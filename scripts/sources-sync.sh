#!/usr/bin/env bash
# Sync a Course's Source History and Source Index with its Source Material. Run last.
# Usage: sources-sync.sh <course> <run-time> [--index-only]
#   <run-time> is YYYY-MM-DDTHH:MM-06:00. With an empty diff, touches nothing.
#   --index-only rewrites index.md from the file system and never touches history.md.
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

write_index() {
  local tmp
  tmp=$(mktemp "$dir/.index.XXXXXX")
  {
    printf '# Source Index: %s\n\n' "$course"
    printf '| Path | Extension | Size | Last change |\n|---|---|---|---|\n'
    list_files "$course" | awk -F'\t' '{ printf "| `%s` | %s | %s | %s |\n", $1, $2, $3, $4 }'
  } >"$tmp"
  mv "$tmp" "$dir/index.md"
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
