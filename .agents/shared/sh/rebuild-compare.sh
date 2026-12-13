#!/usr/bin/env bash
# Check that a rebuilt file keeps every claim, footnote target and Historial bullet (Concepts),
# markdown and code (notebooks) or entry text (glossaries); one new `Formato actualizado (…)`
# Historial bullet is allowed. Prints each difference and exits 1 if there is any.
# Usage: rebuild-compare.sh <before> <after>
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -eq 2 ] || die 2 "usage: rebuild-compare.sh <before> <after>"
[ -f "$1" ] || die 2 "no such file: $1"
[ -f "$2" ] || die 2 "no such file: $2"

py rebuild_compare.py "$1" "$2"
