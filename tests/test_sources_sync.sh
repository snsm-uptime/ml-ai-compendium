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
  assert_eq "$(cat "$(D index.csv)")" $'path,extension,size,last_change\ngraded/hw1.pdf,pdf,182344,2026-09-14T21:03:11\nslides/01.pptx,pptx,5120332,2026-08-30T10:12:00'
  assert_missing "$(D index.md)"
}

test_sync_quotes_paths() {
  vault_new; course_new demo
  mkfile demo 'a,b.md' 1 "2026-01-01 00:00:00"
  mkfile demo 'q"x.md' 2 "2026-01-02 00:00:00"
  mkfile demo 'plain.md' 3 "2026-01-03 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  assert_eq "$(cat "$(D index.csv)")" $'path,extension,size,last_change\n"a,b.md",md,1,2026-01-01T00:00:00\nplain.md,md,3,2026-01-03T00:00:00\n"q""x.md",md,2,2026-01-02T00:00:00'
  local h
  h=$(vault_hash)
  ssync demo 2026-12-09T14:30-06:00
  assert_eq "$(vault_hash)" "$h"
}

test_index_csv_queries() {
  vault_new; course_new demo
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  mkfile demo b.md 2 "2026-02-01 00:00:00"
  mkfile demo 'c, d.pdf' 3 "2026-03-01 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  local idx
  idx=$(D index.csv)
  assert_eq "$(awk -F, 'NR>1 && $(NF-2)=="pdf"' "$idx")" $'a.pdf,pdf,1,2026-01-01T00:00:00\n"c, d.pdf",pdf,3,2026-03-01T00:00:00'
  assert_eq "$(awk -F, 'NR>1 && $NF > "2026-01-15"' "$idx")" $'b.md,md,2,2026-02-01T00:00:00\n"c, d.pdf",pdf,3,2026-03-01T00:00:00'
  assert_eq "$(grep -F 'b.md,' "$idx")" 'b.md,md,2,2026-02-01T00:00:00'
  assert_eq "$(python3 -I -c 'import csv,sys; [print(r["path"], r["size"], sep="|") for r in csv.DictReader(open(sys.argv[1])) if r["path"]==sys.argv[2]]' "$idx" 'c, d.pdf')" 'c, d.pdf|3'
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
  touch -d "2026-01-01 00:00:00" "$(D history.md)" "$(D index.csv)"
  local h
  h=$(vault_hash)
  ssync demo 2026-12-09T14:30-06:00
  assert_eq "$(vault_hash)" "$h"
}

test_index_only() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  ssync demo 2026-12-08T14:30-06:00
  rm "$(D index.csv)"
  printf '# Old index\n\n| Path | Size | Last change |\n|---|---|---|\n| `a.md` | 1 | 2026-01-01T00:00:00 |\n' >"$(D index.md)"
  local hh h
  hh=$(file_hash "$(D history.md)")
  ssync demo 2026-12-09T14:30-06:00 --index-only
  assert_eq "$(cat "$(D index.csv)")" $'path,extension,size,last_change\na.md,md,1,2026-01-01T00:00:00'
  assert_missing "$(D index.md)"
  assert_same_hash "$(D history.md)" "$hh"
  h=$(vault_hash)
  ssync demo 2026-12-09T15:00-06:00 --index-only
  assert_eq "$(vault_hash)" "$h" "a second --index-only changed the vault"
  mkfile demo b.md 1 "2026-01-02 00:00:00"
  ssync demo 2026-12-09T15:30-06:00 --index-only
  assert_contains "$(D index.csv)" 'b.md,md,1,2026-01-02T00:00:00'
  assert_same_hash "$(D history.md)" "$hh"
}

test_bad_arguments() {
  vault_new; course_new demo
  assert_exit 2 ssync demo 2026-12-08
  assert_exit 2 ssync demo 2026-12-08T14:30-05:00
  assert_exit 2 ssync compendium/concepts 2026-12-08T14:30-06:00
  assert_exit 2 ssync demo 2026-12-08T14:30-06:00 --nope
}
