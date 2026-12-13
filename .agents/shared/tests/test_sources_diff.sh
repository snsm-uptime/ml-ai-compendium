# Tests for .agents/shared/sh/sources-diff.sh
# shellcheck shell=bash disable=SC2016 # expected text holds literal backticks

sdiff() { "$REPO_ROOT/.agents/shared/sh/sources-diff.sh" "$@"; }
sync_course() { "$REPO_ROOT/.agents/shared/sh/sources-sync.sh" "$1" 2026-12-08T14:30-06:00 >/dev/null; }
S() { printf '%s' "$COMPENDIUM_DIR/sources/demo/$1"; }

test_added_updated_removed() {
  vault_new; course_new demo
  mkfile demo keep.md 1 "2026-01-01 00:00:00"
  mkfile demo size.md 1 "2026-01-01 00:00:01"
  mkfile demo time.md 1 "2026-01-01 00:00:02"
  mkfile demo gone.md 7 "2026-01-01 00:00:03"
  sync_course demo
  truncate -s 2 "$(S size.md)"; touch -d "2026-01-01 00:00:01" "$(S size.md)"
  touch -d "2026-01-05 00:00:00" "$(S time.md)"
  rm "$(S gone.md)"
  mkfile demo new.md 9 "2026-01-06 00:00:00"
  assert_eq "$(sdiff demo)" $'- removed `gone.md`\n- updated `size.md`\n- updated `time.md`\n- added `new.md`'
}

test_rename_and_graded_moves() {
  vault_new; course_new demo
  mkfile demo b.md 3 "2026-01-01 00:00:00"
  mkfile demo graded/hw.pdf 4 "2026-01-01 00:00:00"
  sync_course demo
  mkdir -p "$(S graded)"
  mv "$(S b.md)" "$(S graded/b.md)"
  mv "$(S graded/hw.pdf)" "$(S hw.pdf)"
  assert_eq "$(sdiff demo)" $'- renamed `b.md` → `graded/b.md`\n- renamed `graded/hw.pdf` → `hw.pdf`'
}

test_ambiguous_rename_is_removed_and_added() {
  vault_new; course_new demo
  mkfile demo a1.md 3 "2026-01-01 00:00:00"
  mkfile demo a2.md 3 "2026-01-01 00:00:00"
  sync_course demo
  mv "$(S a1.md)" "$(S b1.md)"
  mv "$(S a2.md)" "$(S b2.md)"
  assert_eq "$(sdiff demo)" $'- removed `a1.md`\n- removed `a2.md`\n- added `b1.md`\n- added `b2.md`'
}

test_order_and_sorting() {
  vault_new; course_new demo
  mkfile demo z.md 1 "2026-01-01 00:00:00"
  mkfile demo y.md 1 "2026-01-01 00:00:01"
  mkfile demo r.md 5 "2026-01-01 00:00:02"
  mkfile demo u.md 1 "2026-01-01 00:00:03"
  sync_course demo
  rm "$(S z.md)" "$(S y.md)"
  mv "$(S r.md)" "$(S r2.md)"
  touch -d "2026-02-01 00:00:00" "$(S u.md)"
  mkfile demo b.md 1 "2026-03-01 00:00:00"
  mkfile demo a.md 1 "2026-03-01 00:00:01"
  assert_eq "$(sdiff demo)" $'- removed `y.md`\n- removed `z.md`\n- renamed `r.md` → `r2.md`\n- updated `u.md`\n- added `a.md`\n- added `b.md`'
}

test_json_fields() {
  vault_new; course_new demo
  mkfile demo old.PDF 5 "2026-01-01 00:00:00"
  mkfile demo gone.txt 6 "2026-01-01 00:00:01"
  sync_course demo
  mv "$(S old.PDF)" "$(S new.PDF)"
  rm "$(S gone.txt)"
  mkfile demo notes 2 "2026-01-02 03:04:05"
  assert_eq "$(sdiff demo --json | jq -c .)" \
    '[{"kind":"removed","path":"gone.txt","extension":"txt","size":6,"last_change":"2026-01-01T00:00:01"},{"kind":"renamed","path":"new.PDF","from":"old.PDF","extension":"pdf","size":5,"last_change":"2026-01-01T00:00:00"},{"kind":"added","path":"notes","extension":"","size":2,"last_change":"2026-01-02T03:04:05"}]'
}

test_no_index_all_added_and_writes_nothing() {
  vault_new; course_new demo
  mkfile demo b.md 1 "2026-01-01 00:00:00"
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  local h
  h=$(vault_hash)
  assert_eq "$(sdiff demo)" $'- added `a.pdf`\n- added `b.md`'
  sdiff demo --json >/dev/null
  assert_eq "$(vault_hash)" "$h"
}

test_bad_arguments() {
  vault_new; course_new demo
  assert_exit 2 sdiff compendium/concepts
  assert_exit 2 sdiff demo --nope
  assert_exit 2 sdiff
}
