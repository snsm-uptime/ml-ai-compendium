# Shared library for the Compile Sources scripts. Source it; do not execute it.
# shellcheck shell=bash

VAULT=${COMPENDIUM_DIR:-compendium}
VAULT=${VAULT%/}
SOURCES="$VAULT/sources"
export TZ=America/Costa_Rica
SCRIPTS_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# die <code> <message>
die() {
  local code=$1
  shift
  echo "$(basename "$0"): $*" >&2
  exit "$code"
}

# resolve_course <arg>: print the Course name for `<course>` or
# `compendium/sources/<course>`; exit 2 for anything else.
resolve_course() {
  local arg=${1%/} name
  case $arg in
    "$SOURCES"/*) name=${arg#"$SOURCES"/} ;;
    compendium/sources/*) name=${arg#compendium/sources/} ;;
    */*) die 2 "not a Course: $1 (expected <course> or compendium/sources/<course>)" ;;
    *) name=$arg ;;
  esac
  case $name in
    "" | */* | .*) die 2 "not a Course: $1 (expected <course> or compendium/sources/<course>)" ;;
  esac
  [ -d "$SOURCES/$name" ] || die 2 "not a Course: $1 (no folder $SOURCES/$name)"
  printf '%s\n' "$name"
}

# list_courses: every Course folder name, sorted.
list_courses() {
  [ -d "$SOURCES" ] || return 0
  find "$SOURCES" -mindepth 1 -maxdepth 1 -type d ! -name '.*' | sed 's|.*/||' | LC_ALL=C sort
}

# _ext <path>: lowercase extension without the dot; empty when there is none.
_ext_awk='
function ext(p,   b, i) {
  b = p; sub(/.*\//, "", b)
  i = match(b, /\.[^.]*$/)
  if (i <= 1) return ""
  return tolower(substr(b, i + 1))
}'

# file_size / _file_meta: portable across GNU stat (Linux) and BSD stat (macOS).
if stat -c %s . >/dev/null 2>&1; then
  file_size() { stat -c %s "$1"; }
  _file_meta() {
    printf '%s\t%s\n' "$(stat -c %s "$1")" "$(date -r "$1" '+%Y-%m-%dT%H:%M:%S')"
  }
else
  file_size() { stat -f %z "$1"; }
  _file_meta() { stat -f $'%z\t%Sm' -t '%Y-%m-%dT%H:%M:%S' "$1"; }
fi

# list_files <course>: path<TAB>extension<TAB>size<TAB>last_change, sorted by path.
# Skips, at the Course's top level only, GLOSSARY.md, history.md, the Source Index
# (index.csv, and index.md as its legacy name) and rejected.md.
list_files() {
  local dir="$SOURCES/$1" p rel
  (
    cd "$dir"
    while IFS= read -r -d '' p; do
      rel=${p#./}
      case $rel in
        GLOSSARY.md | history.md | index.csv | index.md | rejected.md) continue ;;
      esac
      printf '%s\t%s\n' "$rel" "$(_file_meta "$p")"
    done < <(find . -mindepth 1 \( -name '.*' -prune \) -o -type f ! -name '~$*' -print0)
  ) |
    awk -F'\t' -v OFS='\t' "$_ext_awk"'
      { print $1, ext($1), $2, $3 }' |
    LC_ALL=C sort -t$'\t' -k1,1
}

# read_index <course>: the Source Index in the list_files format. Reads index.csv;
# without it, reads the legacy index.md; without either, prints nothing. Exits 1,
# naming the file, on a bad header or row.
read_index() {
  local dir="$SOURCES/$1"
  if [ -f "$dir/index.csv" ]; then
    _read_index_csv "$dir/index.csv"
  elif [ -f "$dir/index.md" ]; then
    _read_index_md "$dir/index.md"
  fi
}

# _read_index_csv <file>: header path,extension,size,last_change. Only the path may
# be quoted, so the last three comma-separated fields are always extension, size
# and last_change, and the rest is the path. Portable awk: no gawk FPAT.
_read_index_csv() {
  awk -F, -v OFS='\t' "$_ext_awk"'
    function fail(msg) { print "index.csv " msg ": " FILENAME > "/dev/stderr"; bad = 1; exit 1 }
    NR == 1 { if ($0 != "path,extension,size,last_change") fail("has an unexpected header"); next }
    NF < 4 || $(NF - 1) !~ /^[0-9]+$/ { fail("has a bad row at line " NR) }
    {
      path = $1
      for (i = 2; i <= NF - 3; i++) path = path "," $i
      if (substr(path, 1, 1) == "\"") {
        if (length(path) < 2 || substr(path, length(path)) != "\"") fail("has a bad row at line " NR)
        path = substr(path, 2, length(path) - 2)
        gsub(/""/, "\"", path)
      }
      print path, ext(path), $(NF - 1), $NF
    }
    END { if (bad) exit 1; if (NR == 0) fail("has no header") }' "$1" | LC_ALL=C sort -t$'\t' -k1,1
  return "${PIPESTATUS[0]}"
}

# _read_index_md <file>: the legacy Markdown Source Index table. Columns are found
# by header name. Read only while a Course has no index.csv.
_read_index_md() {
  awk -F'|' -v OFS='\t' "$_ext_awk"'
    function trim(s) { gsub(/^[ \t`]+|[ \t`]+$/, "", s); return s }
    !hdr && /^\|/ {
      for (i = 2; i < NF; i++) { h = trim($i); if (h == "Path") p = i; if (h == "Size") s = i; if (h == "Last change") t = i }
      if (!p || !s || !t) { print "index.md has no Path, Size and Last change columns: " FILENAME > "/dev/stderr"; bad = 1; exit 1 }
      hdr = 1; next
    }
    hdr && /^\|[ \t]*:?-/ { next }
    hdr && /^\|/ { path = trim($p); print path, ext(path), trim($s), trim($t) }
    END { if (bad) exit 1 }' "$1" | LC_ALL=C sort -t$'\t' -k1,1
  return "${PIPESTATUS[0]}"
}

# run_time_now: YYYY-MM-DDTHH:MM-06:00
run_time_now() {
  date '+%Y-%m-%dT%H:%M%z' | sed -E 's/([+-][0-9]{2})([0-9]{2})$/\1:\2/'
}

# file_last_change <file>: YYYY-MM-DDTHH:MM:SS
file_last_change() {
  date -r "$1" '+%Y-%m-%dT%H:%M:%S'
}

REPO_DIR=$(cd "$SCRIPTS_DIR/.." && pwd)

# py <helper> <args…>: run a Python helper in the project's `compile` group.
py() {
  local helper=$1
  shift
  uv run -q --project "$REPO_DIR" --group compile python "$SCRIPTS_DIR/py/$helper" "$@"
}
