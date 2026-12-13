#!/usr/bin/env bash
# Append one rejection row to a Course's rejected.md, creating it with its title and header.
# Usage: rejected-append.sh <course> <run-time> <key> <label> <source> <last-change>
# A URL <source> is written as is; a Source Material path is written in backticks.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -eq 6 ] || die 2 "usage: rejected-append.sh <course> <run-time> <key> <label> <source> <last-change>"
course=$(resolve_course "$1")
run_time=$2 key=$3 label=$4 source=$5 last_change=$6
[[ $run_time =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}-06:00$ ]] ||
  die 2 "run time must be YYYY-MM-DDTHH:MM-06:00: $run_time"
[[ $key =~ ^[a-z]+:[A-Za-z0-9:._-]+$ ]] || die 2 "bad item key: $key"

cell() { # escape pipes and flatten newlines
  local s=${1//$'\n'/ }
  printf '%s' "${s//|/\\|}"
}

case $source in
  http://* | https://*) src=$(cell "$source") ;;
  *) src="\`$(cell "$source")\`" ;;
esac

file="$SOURCES/$course/rejected.md"
if [ ! -f "$file" ]; then
  printf '# Rechazados: %s\n\n| Fecha | Elemento | Fuente | Última modificación |\n|---|---|---|---|\n' "$course" >"$file"
fi
# shellcheck disable=SC2016 # literal backticks in the row
printf '| %s | `%s` %s | %s | %s |\n' "$run_time" "$key" "$(cell "$label")" "$src" "$(cell "$last_change")" >>"$file"
