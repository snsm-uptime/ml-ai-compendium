# Repository hygiene for Compile Sources (read-only, runs in the real repository).
# shellcheck shell=bash

ignored() { git -C "$REPO_ROOT" check-ignore -q --no-index "$1"; }

test_ignored_paths() {
  local p
  for p in compendium/sources/x/graded/a.pdf compendium/sources/x/graded/lib/z.pdf \
    compendium/.obsidian/workspace.json compendium/.obsidian/workspace-mobile.json \
    compendium/.obsidian/cache .cache/compile-sources/x/state.json; do
    ignored "$p" || fail "not ignored: $p"
  done
}

test_kept_paths() {
  local p
  for p in compendium/.obsidian/app.json compendium/sources/x/index.csv compendium/sources/x/lib/a.pdf \
    compendium/sources/x/env/a.md compendium/sources/x/notas.log; do
    if ignored "$p"; then fail "ignored: $p"; fi
  done
}

test_no_script_commits() {
  if grep -rn 'git commit' "$REPO_ROOT"/.agents/shared/sh/*.sh "$REPO_ROOT"/.agents/shared/py/ | grep -v '^.*memory-' ; then
    fail "a Compile Sources script runs git commit"
  fi
}
