#!/usr/bin/env bash
# Check that a Derived Example shares no names, values or sentences with its graded extract
# (research R12): an identifier of 4+ characters, a number with 3+ significant digits, or a run
# of 8+ consecutive words. Prints every overlap and exits 1 if there is any.
# Usage: derived-check.sh <graded-extract.txt> <notebook>
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -eq 2 ] || die 2 "usage: derived-check.sh <graded-extract.txt> <notebook>"
[ -f "$1" ] || die 2 "no such file: $1"
[ -f "$2" ] || die 2 "no such file: $2"

py derived_check.py "$1" "$2"
