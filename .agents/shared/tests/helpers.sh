# Sourced by .agents/shared/tests/run.sh before each test file. Fixture vaults and assertions.
# shellcheck shell=bash

REPO_ROOT=$(git rev-parse --show-toplevel)
export REPO_ROOT
export TZ=America/Costa_Rica

fail() {
  echo "assertion failed: $*" >&2
  exit 1
}

skip() {
  echo "skipped: $*" >&2
  exit 0
}

# vault_new: a temporary vault exported as COMPENDIUM_DIR (and a cache root as
# COMPILE_CACHE_DIR), removed when the test exits.
vault_new() {
  TEST_TMP=$(mktemp -d)
  export COMPENDIUM_DIR="$TEST_TMP/vault"
  export COMPILE_CACHE_DIR="$TEST_TMP/cache"
  mkdir -p "$COMPENDIUM_DIR/sources" "$COMPENDIUM_DIR/concepts" "$COMPENDIUM_DIR/examples"
  # shellcheck disable=SC2064
  trap "rm -rf '$TEST_TMP'" EXIT
}

# course_new <course>
course_new() {
  mkdir -p "$COMPENDIUM_DIR/sources/$1"
}

# mkfile <course> <rel> <size> <YYYY-MM-DD HH:MM:SS>
mkfile() {
  local f="$COMPENDIUM_DIR/sources/$1/$2"
  mkdir -p "$(dirname "$f")"
  : >"$f"
  truncate -s "$3" "$f"
  TZ=America/Costa_Rica touch -d "$4" "$f"
}

# vault_hash: one hash over every path, size, mtime and content in the vault.
vault_hash() {
  (cd "$COMPENDIUM_DIR" && find . -printf '%p %s %T@\n' | LC_ALL=C sort && find . -type f -exec sha256sum {} + | LC_ALL=C sort) | sha256sum | cut -d' ' -f1
}

file_hash() {
  sha256sum "$1" | cut -d' ' -f1
}

assert_eq() {
  [ "$1" == "$2" ] || fail "${3:-values differ}"$'\n'"  expected: $(printf '%q' "$2")"$'\n'"  actual:   $(printf '%q' "$1")"
}

# assert_exit <code> <cmd…>
assert_exit() {
  local want=$1 got=0
  shift
  ("$@") >/dev/null 2>&1 || got=$?
  [ "$got" -eq "$want" ] || fail "exit $got, expected $want: $*"
}

assert_contains() {
  grep -qF -- "$2" "$1" || fail "$1 does not contain: $2"
}

assert_not_contains() {
  if grep -qF -- "$2" "$1"; then fail "$1 contains: $2"; fi
}

assert_missing() {
  [ ! -e "$1" ] || fail "$1 exists"
}

assert_same_hash() {
  assert_eq "$(file_hash "$1")" "$2" "$1 changed"
}
