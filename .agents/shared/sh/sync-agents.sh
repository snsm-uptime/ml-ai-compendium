#!/usr/bin/env bash
# Sync provider folders with .agents/, the single source of agent configuration.
# Usage: sync-agents.sh [--check]
#   Links each .agents/skills/<name>/ as .claude/skills/<name> (relative symlink) and removes
#   .claude/skills links whose target is gone. A real folder named like an .agents skill is
#   deleted and replaced by the link (.agents is the source); a real file with that name is an
#   error. Other .claude/skills entries are left alone. --check changes nothing and exits 1 when
#   out of sync.
#   AGENTS_SYNC_ROOT overrides the repository root (for tests).
set -euo pipefail

check=0
case ${1:-} in
  '') ;;
  --check) check=1 ;;
  *) echo "usage: sync-agents.sh [--check]" >&2; exit 2 ;;
esac

root=${AGENTS_SYNC_ROOT:-$(git rev-parse --show-toplevel)}
src=$root/.agents/skills
dst=$root/.claude/skills
[ -d "$src" ] || { echo "sync-agents.sh: no $src" >&2; exit 2; }

drift=0
note() {
  echo "$1"
  drift=1
}

for dir in "$src"/*/; do
  name=$(basename "$dir")
  [ -f "$dir/SKILL.md" ] || continue
  link=$dst/$name
  want=../../.agents/skills/$name
  if [ -L "$link" ]; then
    [ "$(readlink "$link")" = "$want" ] && continue
  elif [ -d "$link" ]; then
    note "replace folder .claude/skills/$name with link -> $want"
    [ "$check" -eq 1 ] || { rm -rf "$link"; ln -s "$want" "$link"; }
    continue
  elif [ -e "$link" ]; then
    echo "sync-agents.sh: $link is a file, not a link; remove it" >&2
    exit 1
  fi
  note "link .claude/skills/$name -> $want"
  [ "$check" -eq 1 ] || { mkdir -p "$dst"; ln -sfn "$want" "$link"; }
done

if [ -d "$dst" ]; then
  for link in "$dst"/*; do
    [ -L "$link" ] && [ ! -e "$link" ] || continue
    note "remove .claude/skills/$(basename "$link") (target gone)"
    [ "$check" -eq 1 ] || rm "$link"
  done
fi

[ "$check" -eq 0 ] || [ "$drift" -eq 0 ]
