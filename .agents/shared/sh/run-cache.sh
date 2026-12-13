#!/usr/bin/env bash
# Run cache for Compile Sources: .cache/compile-sources/<YYYY-MM-DDTHHMM>/
#   run-cache.sh new <update|rebuild> <run-time> <course>…   create the folder and state.json; print it
#   run-cache.sh find <update|rebuild> <course>…             newest kept folder with the same mode and Courses
#   run-cache.sh record <dir> <course>                       store the Course's diff and fingerprints
#   run-cache.sh step <dir> <step>                           record the step reached
#   run-cache.sh stale <dir>                                 fingerprinted paths that changed since recorded
#   run-cache.sh fp <course>/<path>…                         sha256 of the files' path, size and last change
#   run-cache.sh done <dir>                                  delete the folder
# COMPILE_CACHE_DIR overrides the cache root (tests).
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

CACHE_ROOT=${COMPILE_CACHE_DIR:-.cache/compile-sources}
CACHE_ROOT=${CACHE_ROOT%/}
UPDATE_STEPS="diff preflight extract read merge plan write glossary sync done"
REBUILD_STEPS="check plan write glossary sync done"

usage() { die 2 "usage: run-cache.sh new|find|record|step|stale|fp|done …"; }

check_mode() {
  case ${1:-} in update | rebuild) ;; *) die 2 "mode must be update or rebuild: ${1:-}" ;; esac
}

check_dir() {
  [ -f "${1:-}/state.json" ] || die 2 "not a run cache folder: ${1:-}"
}

# fingerprint <course>/<path>: path<TAB>size<TAB>last_change ("-" for a missing file)
fingerprint() {
  local f="$SOURCES/$1"
  if [ -f "$f" ]; then
    printf '%s\t%s\t%s\n' "$1" "$(file_size "$f")" "$(file_last_change "$f")"
  else
    printf '%s\t-\t-\n' "$1"
  fi
}

sorted_courses_json() {
  printf '%s\n' "$@" | LC_ALL=C sort -u | jq -R . | jq -sc .
}

cmd=${1:-}
[ -n "$cmd" ] || usage
shift

case $cmd in
  new)
    [ "$#" -ge 3 ] || usage
    mode=$1 run_time=$2
    shift 2
    check_mode "$mode"
    [[ $run_time =~ ^([0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}):([0-9]{2})-06:00$ ]] ||
      die 2 "run time must be YYYY-MM-DDTHH:MM-06:00: $run_time"
    name="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
    courses=()
    for c in "$@"; do courses+=("$(resolve_course "$c")"); done
    mkdir -p "$CACHE_ROOT"
    dir="$CACHE_ROOT/$name" n=2
    while [ -e "$dir" ]; do dir="$CACHE_ROOT/$name-$n"; n=$((n + 1)); done
    mkdir -p "$dir"
    first="diff"
    [ "$mode" = rebuild ] && first=check
    jq -n --arg mode "$mode" --arg rt "$run_time" --arg step "$first" --argjson courses "$(sorted_courses_json "${courses[@]}")" \
      '{mode: $mode, run_time: $rt, courses: $courses, step: $step, fingerprints: {}, diff: {}}' >"$dir/state.json"
    printf '%s\n' "$dir"
    ;;
  find)
    [ "$#" -ge 2 ] || usage
    mode=$1
    shift
    check_mode "$mode"
    courses=()
    for c in "$@"; do courses+=("$(resolve_course "$c")"); done
    want=$(sorted_courses_json "${courses[@]}")
    [ -d "$CACHE_ROOT" ] || exit 0
    while IFS= read -r d; do
      [ -f "$d/state.json" ] || continue
      if jq -e --arg mode "$mode" --argjson want "$want" '.mode == $mode and (.courses | sort) == $want' "$d/state.json" >/dev/null 2>&1; then
        printf '%s\n' "$d"
        exit 0
      fi
    done < <(find "$CACHE_ROOT" -mindepth 1 -maxdepth 1 -type d | LC_ALL=C sort -r)
    ;;
  record)
    [ "$#" -eq 2 ] || usage
    dir=$1
    check_dir "$dir"
    course=$(resolve_course "$2")
    diff_json=$("$SCRIPTS_DIR/sources-diff.sh" "$course" --json)
    fps=$(jq -r '.[] | select(.kind != "removed") | .path' <<<"$diff_json" | while IFS= read -r p; do
      fingerprint "$course/$p"
    done | jq -Rn '[inputs | split("\t") | {key: .[0], value: {size: (.[1] | tonumber), last_change: .[2]}}] | from_entries')
    tmp=$(mktemp "$dir/.state.XXXXXX")
    jq --arg c "$course" --argjson d "$diff_json" --argjson f "$fps" \
      '.diff[$c] = $d | .fingerprints = ((.fingerprints | with_entries(select(.key | startswith($c + "/") | not))) + $f)' \
      "$dir/state.json" >"$tmp"
    mv "$tmp" "$dir/state.json"
    ;;
  step)
    [ "$#" -eq 2 ] || usage
    dir=$1 step=$2
    check_dir "$dir"
    mode=$(jq -r .mode "$dir/state.json")
    steps=$UPDATE_STEPS
    [ "$mode" = rebuild ] && steps=$REBUILD_STEPS
    case " $steps " in *" $step "*) ;; *) die 2 "step for $mode must be one of: $steps" ;; esac
    tmp=$(mktemp "$dir/.state.XXXXXX")
    jq --arg s "$step" '.step = $s' "$dir/state.json" >"$tmp"
    mv "$tmp" "$dir/state.json"
    ;;
  stale)
    [ "$#" -eq 1 ] || usage
    dir=$1
    check_dir "$dir"
    jq -r '.fingerprints | to_entries[] | [.key, (.value.size | tostring), .value.last_change] | @tsv' "$dir/state.json" |
      while IFS=$'\t' read -r p size lc; do
        [ "$(fingerprint "$p")" = "$p"$'\t'"$size"$'\t'"$lc" ] || printf '%s\n' "$p"
      done | LC_ALL=C sort
    ;;
  fp)
    [ "$#" -ge 1 ] || usage
    for p in "$@"; do fingerprint "$p"; done | LC_ALL=C sort | sha256sum | cut -d' ' -f1
    ;;
  done)
    [ "$#" -eq 1 ] || usage
    dir=$1
    check_dir "$dir"
    case $(cd "$dir" && pwd) in
      "$(cd "$CACHE_ROOT" && pwd)"/*) rm -rf "$dir" ;;
      *) die 2 "refusing to delete a folder outside $CACHE_ROOT: $dir" ;;
    esac
    ;;
  *) usage ;;
esac
