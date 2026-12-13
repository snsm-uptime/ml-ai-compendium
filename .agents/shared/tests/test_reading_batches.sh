# Tests for .agents/shared/sh/reading-batches.sh
# shellcheck shell=bash

rb() { "$REPO_ROOT/.agents/shared/sh/reading-batches.sh" "$@"; }

# meta <rel> <tokens> <units> <unit_name> <outline-json> [<view-json>]
meta() {
  local f="$CACHE/extract/demo/$1.meta.json"
  mkdir -p "$(dirname "$f")"
  jq -n --arg p "$1" --argjson t "$2" --argjson u "$3" --arg n "$4" --argjson o "$5" --argjson v "${6:-[]}" \
    '{path: $p, format: ($p | split(".") | last), units: $u, unit_name: $n, tokens: $t, view: $v, outline: $o}' >"$f"
}

setup() {
  vault_new; course_new demo
  CACHE="$TEST_TMP/run"
  mkdir -p "$CACHE"
}

test_small_files_packed_in_path_order() {
  setup
  meta d.md 50000 10 line '[]'
  meta c/x.md 20000 10 line '[]'
  meta b.md 30000 10 line '[]'
  meta a.md 20000 10 line '[]'
  assert_eq "$(rb demo "$CACHE")" 3
  assert_eq "$(jq -c 'map([.id, .kind, .files])' "$CACHE/batches/demo.json")" \
    '[["b01","small",["a.md","b.md"]],["b02","small",["c/x.md"]],["b03","small",["d.md"]]]'
}

test_small_packing_limit() {
  setup
  meta a.md 20000 10 line '[]'
  meta b.md 30000 10 line '[]'
  meta c.md 20000 10 line '[]'
  meta d.md 50000 10 line '[]'
  assert_eq "$(rb demo "$CACHE")" 3
  assert_eq "$(jq -c 'map(.files)' "$CACHE/batches/demo.json")" '[["a.md","b.md"],["c.md"],["d.md"]]'
  assert_eq "$(jq -c 'map(.tokens)' "$CACHE/batches/demo.json")" '[50000,20000,50000]'
}

test_large_file_split_by_outline_then_deeper_then_ranges() {
  setup
  # 150 pages of 1000 tokens. Cap. 1 (1-40) fits. Cap. 2 (41-150) is too large: 2.1 (41-120)
  # is still too large and becomes fixed 20-page ranges; 2.2 (121-150) fits.
  meta book.pdf 150000 150 page '[
    {"title":"Cap. 1","level":1,"start":1,"end":40},
    {"title":"Cap. 2","level":1,"start":41,"end":150},
    {"title":"2.1","level":2,"start":41,"end":120},
    {"title":"2.2","level":2,"start":121,"end":150}]'
  rb demo "$CACHE" >/dev/null
  assert_eq "$(jq -c 'map([.kind, .file, .start, .end, .title, .no_outline])' "$CACHE/batches/demo.json")" \
    '[["section","book.pdf",1,40,"Cap. 1",false],["section","book.pdf",41,60,"2.1",false],["section","book.pdf",61,80,"2.1",false],["section","book.pdf",81,100,"2.1",false],["section","book.pdf",101,120,"2.1",false],["section","book.pdf",121,150,"2.2",false]]'
}

test_small_outline_sections_packed() {
  setup
  # 90 slides of 1000 tokens, one outline entry per slide: packed into 60-slide sections.
  meta deck.pptx 90000 90 slide "$(jq -nc '[range(1; 91) | {title: "S\(.)", level: 1, start: ., end: .}]')"
  rb demo "$CACHE" >/dev/null
  assert_eq "$(jq -c 'map([.start, .end])' "$CACHE/batches/demo.json")" '[[1,60],[61,90]]'
}

test_view_pages_add_tokens() {
  setup
  # 50k of text plus 4 view pages = 62k: large, no outline → fixed ranges.
  meta s.pdf 62000 30 page '[]' '[1,2,3,4]'
  rb demo "$CACHE" >/dev/null
  assert_eq "$(jq -c 'map([.start, .end, .no_outline])' "$CACHE/batches/demo.json")" '[[1,20,true],[21,30,true]]'
}

test_no_outline_fixed_ranges() {
  setup
  meta deck.pptx 90000 45 slide '[]'
  assert_eq "$(rb demo "$CACHE")" 3
  assert_eq "$(jq -c 'map([.file, .start, .end, .no_outline])' "$CACHE/batches/demo.json")" \
    '[["deck.pptx",1,20,true],["deck.pptx",21,40,true],["deck.pptx",41,45,true]]'
}

test_empty_extract() {
  setup
  assert_eq "$(rb demo "$CACHE")" 0
  assert_eq "$(cat "$CACHE/batches/demo.json")" "[]"
}
