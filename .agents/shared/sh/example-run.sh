#!/usr/bin/env bash
# Execute an Example notebook and store it stripped (research R11).
# Usage: example-run.sh <notebook> [<target>]
# Runs a copy in a temporary folder; on success strips it (every execution_count null; no
# metadata.kernelspec, metadata.language_info.version or metadata.widgets) and moves it to
# <target> (default: <notebook>). On failure exits 1, prints the last 20 lines of the error
# and leaves <target> untouched.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -ge 1 ] && [ "$#" -le 2 ] || die 2 "usage: example-run.sh <notebook> [<target>]"
nb=$1 target=${2:-$1}
[ -f "$nb" ] || die 2 "no such notebook: $nb"
case $nb in *.ipynb) ;; *) die 2 "not a notebook: $nb" ;; esac

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
copy="$work/$(basename "$nb")"
cp "$nb" "$copy"

if ! (cd "$work" && uv run -q --project "$REPO_DIR" --group examples jupyter nbconvert --to notebook --execute --inplace \
  --ExecutePreprocessor.timeout=600 --ExecutePreprocessor.kernel_name=python3 "$(basename "$copy")") >"$work/log" 2>&1; then
  echo "example-run.sh: $nb failed:" >&2
  tail -n 20 "$work/log" >&2
  exit 1
fi

jq --indent 1 '
  .cells |= map(
    (if has("execution_count") then .execution_count = null else . end)
    | (if has("outputs") then .outputs |= map(if has("execution_count") then .execution_count = null else . end) else . end))
  | del(.metadata.kernelspec, .metadata.language_info.version, .metadata.widgets)' "$copy" >"$work/stripped.ipynb"

mkdir -p "$(dirname "$target")"
mv "$work/stripped.ipynb" "$target"
