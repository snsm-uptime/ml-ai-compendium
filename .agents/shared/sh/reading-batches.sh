#!/usr/bin/env bash
# Split a Course's extracted Source Material into reading batches (research R6).
# Usage: reading-batches.sh <course> <cache-dir>
# Reads <cache-dir>/extract/<course>/**/*.meta.json, writes <cache-dir>/batches/<course>.json
# and prints the number of batches.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -eq 2 ] || die 2 "usage: reading-batches.sh <course> <cache-dir>"
course=$(resolve_course "$1")
cache=${2%/}
[ -d "$cache" ] || die 2 "no such cache folder: $cache"

py reading_batches.py "$cache/extract/$course" "$cache/batches/$course.json"
