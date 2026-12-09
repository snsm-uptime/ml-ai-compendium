# Tests for scripts/sources-sync.sh
# shellcheck shell=bash disable=SC2016 # expected text holds literal backticks

ssync() { "$REPO_ROOT/scripts/sources-sync.sh" "$@"; }
D() { printf '%s' "$COMPENDIUM_DIR/sources/demo/$1"; }

test_first_sync_writes_history_and_index() {
  vault_new; course_new demo
  mkfile demo slides/01.pptx 5120332 "2026-08-30 10:12:00"
  mkfile demo graded/hw1.pdf 182344 "2026-09-14 21:03:11"
  ssync demo 2026-12-08T14:30-06:00
  assert_eq "$(cat "$(D history.md)")" $'# Source History: demo\n\n## 2026-12-08T14:30-06:00\n\n- added `graded/hw1.pdf`\n- added `slides/01.pptx`'
  assert_eq "$(cat "$(D index.md)")" $'# Source Index: demo\n\n| Path | Extension | Size | Last change |\n|---|---|---|---|\n| `graded/hw1.pdf` | pdf | 182344 | 2026-09-14T21:03:11 |\n| `slides/01.pptx` | pptx | 5120332 | 2026-08-30T10:12:00 |'
}

test_second_sync_appends_heading() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  mkfile demo b.md 1 "2026-01-02 00:00:00"
  ssync demo 2026-12-09T09:05-06:00
  assert_eq "$(grep -c '^# Source History' "$(D history.md)")" 1
  assert_eq "$(tail -n 4 "$(D history.md)")" $'\n## 2026-12-09T09:05-06:00\n\n- added `b.md`'
}

test_empty_diff_touches_nothing() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  touch -d "2026-01-01 00:00:00" "$(D history.md)" "$(D index.md)"
  local h
  h=$(vault_hash)
  ssync demo 2026-12-09T14:30-06:00
  assert_eq "$(vault_hash)" "$h"
}

test_index_only() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  printf '# Old index\n\n| Path | Size | Last change |\n|---|---|---|\n| `a.md` | 1 | 2026-01-01T00:00:00 |\n' >"$(D index.md)"
  local hh
  hh=$(file_hash "$(D history.md)")
  ssync demo 2026-12-09T14:30-06:00 --index-only
  assert_contains "$(D index.md)" '# Source Index: demo'
  assert_contains "$(D index.md)" '| `a.md` | md | 1 | 2026-01-01T00:00:00 |'
  assert_same_hash "$(D history.md)" "$hh"
  mkfile demo b.md 1 "2026-01-02 00:00:00"
  ssync demo 2026-12-09T15:30-06:00 --index-only
  assert_contains "$(D index.md)" '`b.md`'
  assert_same_hash "$(D history.md)" "$hh"
}

test_bad_arguments() {
  vault_new; course_new demo
  assert_exit 2 ssync demo 2026-12-08
  assert_exit 2 ssync demo 2026-12-08T14:30-05:00
  assert_exit 2 ssync compendium/concepts 2026-12-08T14:30-06:00
  assert_exit 2 ssync demo 2026-12-08T14:30-06:00 --nope
}
