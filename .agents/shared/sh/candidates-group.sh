#!/usr/bin/env bash
# Group a Course's reader proposals by slug, then by English name (case and accents ignored).
# Usage: candidates-group.sh <cache-dir> <course>
# Reads <cache-dir>/proposals/<course>/*.json, writes <cache-dir>/proposals/<course>.grouped.json.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -eq 2 ] || die 2 "usage: candidates-group.sh <cache-dir> <course>"
cache=${1%/}
course=$(resolve_course "$2")
[ -d "$cache" ] || die 2 "no such cache folder: $cache"

py candidates_group.py "$cache/proposals/$course" "$cache/proposals/$course.grouped.json"
