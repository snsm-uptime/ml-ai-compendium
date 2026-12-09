# Tests for scripts/compile-common.sh
# shellcheck shell=bash disable=SC2016 # expected text holds literal backticks

common() {
  # shellcheck source=scripts/compile-common.sh
  source "$REPO_ROOT/scripts/compile-common.sh"
}

test_resolve_course_accepts_both_forms() {
  vault_new; course_new demo; common
  assert_eq "$(resolve_course demo)" demo
  assert_eq "$(resolve_course "$COMPENDIUM_DIR/sources/demo/")" demo
  assert_eq "$(resolve_course compendium/sources/demo)" demo
}

test_resolve_course_rejects_other_paths() {
  vault_new; course_new demo; mkdir -p "$COMPENDIUM_DIR/sources/demo/sub"; common
  assert_exit 2 resolve_course compendium/concepts
  assert_exit 2 resolve_course "$COMPENDIUM_DIR/concepts"
  assert_exit 2 resolve_course missing
  assert_exit 2 resolve_course compendium/sources/demo/sub
  assert_exit 2 resolve_course ""
}

test_list_files_excludes_meta_and_hidden() {
  vault_new; course_new demo
  for f in GLOSSARY.md history.md index.md rejected.md .hidden '.git/x.md' 'sub/.dot/y.md' '~$book.xlsx' 'sub/~$tmp.docx'; do
    mkfile demo "$f" 1 "2026-01-01 00:00:00"
  done
  mkfile demo "Notes.PDF" 10 "2026-02-03 04:05:06"
  mkfile demo "graded/hw.pdf" 20 "2026-02-03 04:05:07"
  mkfile demo "B.md" 1 "2026-02-03 04:05:08"
  mkfile demo "sub/GLOSSARY.md" 2 "2026-02-03 04:05:09"
  mkfile demo "noext" 3 "2026-02-03 04:05:10"
  common
  local want
  want=$(printf '%s\n' \
    $'B.md\tmd\t1\t2026-02-03T04:05:08' \
    $'Notes.PDF\tpdf\t10\t2026-02-03T04:05:06' \
    $'graded/hw.pdf\tpdf\t20\t2026-02-03T04:05:07' \
    $'noext\t\t3\t2026-02-03T04:05:10' \
    $'sub/GLOSSARY.md\tmd\t2\t2026-02-03T04:05:09')
  assert_eq "$(list_files demo)" "$want"
}

test_read_index_round_trips() {
  vault_new; course_new demo
  mkfile demo "a.pdf" 10 "2026-02-03 04:05:06"
  mkfile demo "graded/b.md" 5 "2026-02-03 04:05:07"
  cat >"$COMPENDIUM_DIR/sources/demo/index.md" <<'MD'
# Source Index: demo

| Path | Extension | Size | Last change |
|---|---|---|---|
| `a.pdf` | pdf | 10 | 2026-02-03T04:05:06 |
| `graded/b.md` | md | 5 | 2026-02-03T04:05:07 |
MD
  common
  assert_eq "$(read_index demo)" "$(list_files demo)"
}

test_read_index_finds_columns_by_name() {
  vault_new; course_new demo
  cat >"$COMPENDIUM_DIR/sources/demo/index.md" <<'MD'
| Last change | Size | Path |
|---|---|---|
| 2026-02-03T04:05:06 | 10 | `a.pdf` |
MD
  common
  assert_eq "$(read_index demo)" $'a.pdf\tpdf\t10\t2026-02-03T04:05:06'
}

test_read_index_fails_without_columns() {
  vault_new; course_new demo
  printf '| Path | Size |\n|---|---|\n| `a` | 1 |\n' >"$COMPENDIUM_DIR/sources/demo/index.md"
  common
  assert_exit 1 read_index demo
}

test_run_time_now_format() {
  common
  [[ $(run_time_now) =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}-06:00$ ]] || fail "bad run time $(run_time_now)"
}
