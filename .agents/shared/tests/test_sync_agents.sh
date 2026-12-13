# sync-agents.sh: .claude/skills mirrors .agents/skills through relative symlinks.
# shellcheck shell=bash

sync_fixture() {
  TEST_TMP=$(mktemp -d)
  export AGENTS_SYNC_ROOT=$TEST_TMP
  mkdir -p "$TEST_TMP/.agents/skills/a" "$TEST_TMP/.agents/skills/b" "$TEST_TMP/.agents/skills/notes"
  touch "$TEST_TMP/.agents/skills/a/SKILL.md" "$TEST_TMP/.agents/skills/b/SKILL.md"
  # shellcheck disable=SC2064
  trap "rm -rf '$TEST_TMP'" EXIT
}

test_repo_in_sync() {
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" --check || fail "run .agents/shared/sh/sync-agents.sh"
}

test_links_skills() {
  sync_fixture
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" >/dev/null
  [ "$(readlink "$TEST_TMP/.claude/skills/a")" = ../../.agents/skills/a ] || fail "a not linked"
  [ -f "$TEST_TMP/.claude/skills/b/SKILL.md" ] || fail "b does not resolve"
  [ ! -e "$TEST_TMP/.claude/skills/notes" ] || fail "folder without SKILL.md linked"
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" --check || fail "not in sync after sync"
}

test_check_reports_drift() {
  sync_fixture
  if "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" --check >/dev/null; then fail "drift not reported"; fi
  [ ! -e "$TEST_TMP/.claude/skills" ] || fail "--check wrote files"
}

test_removes_dangling() {
  sync_fixture
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" >/dev/null
  rm -r "$TEST_TMP/.agents/skills/b"
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" >/dev/null
  [ ! -L "$TEST_TMP/.claude/skills/b" ] || fail "dangling link kept"
}

test_replaces_matching_folder() {
  sync_fixture
  mkdir -p "$TEST_TMP/.claude/skills/a" "$TEST_TMP/.claude/skills/custom"
  touch "$TEST_TMP/.claude/skills/a/SKILL.md" "$TEST_TMP/.claude/skills/custom/SKILL.md"
  if "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" --check >/dev/null; then fail "folder not reported"; fi
  [ ! -L "$TEST_TMP/.claude/skills/a" ] || fail "--check replaced folder"
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" >/dev/null
  [ "$(readlink "$TEST_TMP/.claude/skills/a")" = ../../.agents/skills/a ] || fail "folder not replaced"
  [ -f "$TEST_TMP/.claude/skills/custom/SKILL.md" ] || fail "unmatched folder touched"
  "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" --check || fail "not in sync after sync"
}

test_refuses_real_file() {
  sync_fixture
  mkdir -p "$TEST_TMP/.claude/skills"
  touch "$TEST_TMP/.claude/skills/a"
  if "$REPO_ROOT/.agents/shared/sh/sync-agents.sh" 2>/dev/null; then fail "real file overwritten"; fi
}
