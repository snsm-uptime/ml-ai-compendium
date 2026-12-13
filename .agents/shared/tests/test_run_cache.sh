# Tests for .agents/shared/sh/run-cache.sh
# shellcheck shell=bash

rc() { "$REPO_ROOT/.agents/shared/sh/run-cache.sh" "$@"; }

test_new_creates_state() {
  vault_new; course_new b; course_new a
  local dir
  dir=$(rc new update 2026-12-08T14:30-06:00 b a)
  assert_eq "$dir" "$COMPILE_CACHE_DIR/2026-12-08T1430"
  assert_eq "$(jq -c '[.mode, .run_time, .courses, .step, .fingerprints, .diff]' "$dir/state.json")" \
    '["update","2026-12-08T14:30-06:00",["a","b"],"diff",{},{}]'
}

test_new_rejects_bad_mode() {
  vault_new; course_new a
  assert_exit 2 rc new other 2026-12-08T14:30-06:00 a
  assert_exit 2 rc new update 2026-12-08 a
}

test_find_matches_mode_and_courses() {
  vault_new; course_new a; course_new b
  local d1 d2
  d1=$(rc new update 2026-12-08T14:30-06:00 a b)
  d2=$(rc new update 2026-12-08T15:30-06:00 b a)
  rc new rebuild 2026-12-08T16:30-06:00 a b >/dev/null
  rc new update 2026-12-08T17:30-06:00 a >/dev/null
  assert_eq "$(rc find update a b)" "$d2"
  assert_eq "$(rc find update b)" ""
  rc "done" "$d2"
  assert_eq "$(rc find update b a)" "$d1"
}

test_find_empty_without_cache() {
  vault_new; course_new a
  assert_eq "$(rc find update a)" ""
}

test_step_and_done() {
  vault_new; course_new a
  local dir
  dir=$(rc new update 2026-12-08T14:30-06:00 a)
  rc step "$dir" plan
  assert_eq "$(jq -r .step "$dir/state.json")" plan
  assert_exit 2 rc step "$dir" check
  rc "done" "$dir"
  assert_missing "$dir"
}

test_rebuild_steps() {
  vault_new; course_new a
  local dir
  dir=$(rc new rebuild 2026-12-08T14:30-06:00 a)
  assert_eq "$(jq -r .step "$dir/state.json")" check
  rc step "$dir" write
  assert_exit 2 rc step "$dir" extract
}

test_fp_stable_and_sensitive() {
  vault_new; course_new a
  mkfile a x.pdf 10 "2026-01-01 00:00:00"
  mkfile a y.md 5 "2026-01-01 00:00:00"
  local h1 h2
  h1=$(rc fp a/x.pdf a/y.md)
  h2=$(rc fp a/y.md a/x.pdf)
  assert_eq "$h1" "$h2" "fp depends on argument order"
  [[ $h1 =~ ^[0-9a-f]{64}$ ]] || fail "not a sha256: $h1"
  assert_eq "$(rc fp a/x.pdf a/y.md)" "$h1" "fp not stable"
  touch -d "2026-01-02 00:00:00" "$COMPENDIUM_DIR/sources/a/y.md"
  [ "$(rc fp a/x.pdf a/y.md)" != "$h1" ] || fail "fp ignores touch"
  local h3
  h3=$(rc fp a/x.pdf a/y.md)
  rm "$COMPENDIUM_DIR/sources/a/y.md"
  [ "$(rc fp a/x.pdf a/y.md)" != "$h3" ] || fail "fp ignores removal"
}

test_record_stores_diff_and_fingerprints() {
  vault_new; course_new a
  mkfile a x.pdf 10 "2026-01-01 00:00:00"
  local dir
  dir=$(rc new update 2026-12-08T14:30-06:00 a)
  rc record "$dir" a
  assert_eq "$(jq -c '.fingerprints' "$dir/state.json")" '{"a/x.pdf":{"size":10,"last_change":"2026-01-01T00:00:00"}}'
  assert_eq "$(jq -c '.diff.a | map([.kind, .path])' "$dir/state.json")" '[["added","x.pdf"]]'
}

test_stale_lists_changed_fingerprints() {
  vault_new; course_new a
  mkfile a x.pdf 10 "2026-01-01 00:00:00"
  mkfile a y.md 5 "2026-01-01 00:00:00"
  mkfile a z.md 5 "2026-01-01 00:00:00"
  local dir
  dir=$(rc new update 2026-12-08T14:30-06:00 a)
  rc record "$dir" a
  assert_eq "$(rc stale "$dir")" ""
  touch -d "2026-01-03 00:00:00" "$COMPENDIUM_DIR/sources/a/y.md"
  rm "$COMPENDIUM_DIR/sources/a/z.md"
  assert_eq "$(rc stale "$dir")" $'a/y.md\na/z.md'
}
