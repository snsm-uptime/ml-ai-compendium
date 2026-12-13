# Tests for .agents/shared/sh/sources-changed.sh
# shellcheck shell=bash

changed() { "$REPO_ROOT/.agents/shared/sh/sources-changed.sh" "$@"; }
sync_course() { "$REPO_ROOT/.agents/shared/sh/sources-sync.sh" "$1" 2026-12-08T14:30-06:00 >/dev/null; }

test_course_without_index_is_changed() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  assert_eq "$(changed)" demo
  assert_eq "$(changed demo)" demo
}

test_empty_course_without_index_is_not_changed() {
  vault_new; course_new empty
  assert_eq "$(changed)" ""
}

test_course_matching_index_is_not_printed() {
  vault_new; course_new b; course_new a; course_new c
  mkfile a x.md 1 "2026-01-01 00:00:00"
  mkfile b x.md 1 "2026-01-01 00:00:00"
  mkfile c x.md 1 "2026-01-01 00:00:00"
  sync_course c
  assert_eq "$(changed)" $'a\nb'
  touch -d "2026-01-02 00:00:00" "$COMPENDIUM_DIR/sources/c/x.md"
  assert_eq "$(changed)" $'a\nb\nc'
}

test_nothing_changed_prints_nothing() {
  vault_new; course_new a
  mkfile a x.md 1 "2026-01-01 00:00:00"
  sync_course a
  assert_eq "$(changed)" ""
  assert_eq "$(changed a)" ""
}

test_invalid_path_exits_2() {
  vault_new; course_new a
  assert_exit 2 changed compendium/concepts
  assert_exit 2 changed nope
}

test_writes_nothing() {
  vault_new; course_new a
  mkfile a x.md 1 "2026-01-01 00:00:00"
  local h
  h=$(vault_hash)
  changed >/dev/null
  changed a >/dev/null
  assert_eq "$(vault_hash)" "$h" "sources-changed.sh wrote to the vault"
}

test_csv_index_is_not_listed_as_source_material() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  sync_course demo
  assert_eq "$(changed)" ""
  assert_eq "$("$REPO_ROOT/.agents/shared/sh/sources-diff.sh" demo)" ""
}

test_nested_index_csv_is_source_material() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  sync_course demo
  mkfile demo sub/index.csv 2 "2026-01-02 00:00:00"
  assert_eq "$(changed)" demo
  assert_eq "$("$REPO_ROOT/.agents/shared/sh/sources-diff.sh" demo)" '- added `sub/index.csv`'
}
