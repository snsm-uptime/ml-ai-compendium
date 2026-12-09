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
  for f in GLOSSARY.md history.md index.csv index.md rejected.md .hidden '.git/x.md' 'sub/.dot/y.md' '~$book.xlsx' 'sub/~$tmp.docx'; do
    mkfile demo "$f" 1 "2026-01-01 00:00:00"
  done
  mkfile demo "Notes.PDF" 10 "2026-02-03 04:05:06"
  mkfile demo "graded/hw.pdf" 20 "2026-02-03 04:05:07"
  mkfile demo "B.md" 1 "2026-02-03 04:05:08"
  mkfile demo "sub/GLOSSARY.md" 2 "2026-02-03 04:05:09"
  mkfile demo "noext" 3 "2026-02-03 04:05:10"
  mkfile demo "sub/index.csv" 4 "2026-02-03 04:05:11"
  mkfile demo "sub/index.md" 5 "2026-02-03 04:05:12"
  common
  local want
  want=$(printf '%s\n' \
    $'B.md\tmd\t1\t2026-02-03T04:05:08' \
    $'Notes.PDF\tpdf\t10\t2026-02-03T04:05:06' \
    $'graded/hw.pdf\tpdf\t20\t2026-02-03T04:05:07' \
    $'noext\t\t3\t2026-02-03T04:05:10' \
    $'sub/GLOSSARY.md\tmd\t2\t2026-02-03T04:05:09' \
    $'sub/index.csv\tcsv\t4\t2026-02-03T04:05:11' \
    $'sub/index.md\tmd\t5\t2026-02-03T04:05:12')
  assert_eq "$(list_files demo)" "$want"
}

# csv_index <line…>: write the demo Course's index.csv, one argument per line.
csv_index() {
  printf '%s\n' "$@" >"$COMPENDIUM_DIR/sources/demo/index.csv"
}

test_read_index_round_trips() {
  vault_new; course_new demo
  mkfile demo "a.pdf" 10 "2026-02-03 04:05:06"
  mkfile demo "graded/b.md" 5 "2026-02-03 04:05:07"
  csv_index path,extension,size,last_change \
    a.pdf,pdf,10,2026-02-03T04:05:06 \
    graded/b.md,md,5,2026-02-03T04:05:07
  common
  assert_eq "$(read_index demo)" "$(list_files demo)"
}

test_read_index_unquotes_paths() {
  vault_new; course_new demo
  csv_index path,extension,size,last_change \
    '"notes, week ""1"".md",md,7,2026-02-03T04:05:06' \
    '"q""x.md",md,8,2026-02-03T04:05:07'
  common
  assert_eq "$(read_index demo)" "$(printf '%s\n' \
    $'notes, week "1".md\tmd\t7\t2026-02-03T04:05:06' \
    $'q"x.md\tmd\t8\t2026-02-03T04:05:07')"
}

test_read_index_empty_extension() {
  vault_new; course_new demo
  csv_index path,extension,size,last_change noext,,3,2026-02-03T04:05:10
  common
  assert_eq "$(read_index demo)" $'noext\t\t3\t2026-02-03T04:05:10'
}

test_read_index_header_only() {
  vault_new; course_new demo
  csv_index path,extension,size,last_change
  common
  assert_eq "$(read_index demo)" ""
}

test_read_index_fails_on_bad_header() {
  vault_new; course_new demo
  csv_index 'Path,Size,Last change' a.md,1,2026-01-01T00:00:00
  common
  assert_exit 1 read_index demo
  local err
  err=$(read_index demo 2>&1 >/dev/null) || true
  [[ $err == *"$COMPENDIUM_DIR/sources/demo/index.csv"* ]] || fail "stderr does not name the file: $err"
}

test_read_index_fails_on_bad_row() {
  vault_new; course_new demo
  csv_index path,extension,size,last_change md,1,2026-01-01T00:00:00
  common
  assert_exit 1 read_index demo
  csv_index path,extension,size,last_change a.md,md,1k,2026-01-01T00:00:00
  assert_exit 1 read_index demo
}

test_read_index_falls_back_to_legacy_md() {
  vault_new; course_new demo
  cat >"$COMPENDIUM_DIR/sources/demo/index.md" <<'MD'
# Source Index: demo

| Path | Extension | Size | Last change |
|---|---|---|---|
| `a.pdf` | pdf | 10 | 2026-02-03T04:05:06 |
| `graded/b.md` | md | 5 | 2026-02-03T04:05:07 |
MD
  common
  assert_eq "$(read_index demo)" "$(printf '%s\n' \
    $'a.pdf\tpdf\t10\t2026-02-03T04:05:06' \
    $'graded/b.md\tmd\t5\t2026-02-03T04:05:07')"
}

test_read_index_prefers_csv_over_md() {
  vault_new; course_new demo
  printf '| Path | Size | Last change |\n|---|---|---|\n| `old.md` | 1 | 2026-01-01T00:00:00 |\n' >"$COMPENDIUM_DIR/sources/demo/index.md"
  csv_index path,extension,size,last_change new.md,md,2,2026-01-02T00:00:00
  common
  assert_eq "$(read_index demo)" $'new.md\tmd\t2\t2026-01-02T00:00:00'
}

test_read_index_without_index_prints_nothing() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  common
  assert_eq "$(read_index demo)" ""
}

test_run_time_now_format() {
  common
  [[ $(run_time_now) =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}-06:00$ ]] || fail "bad run time $(run_time_now)"
}
