#!/usr/bin/env bash
# Redact one line of content and append it as `HH:MM<TAB>content` to today's
# docs/memory/<ddMMYY>.md (Costa Rica time). Usage: memory-append.sh '<content>'
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

if [ "$#" -ne 1 ] || [ -z "$1" ]; then
  echo "usage: memory-append.sh '<one line of content>'" >&2
  exit 1
fi
case $1 in
  *$'\n'* | *$'\r'*)
    echo "memory-append.sh: content must be a single line" >&2
    exit 1
    ;;
esac

# HARNESS_NOW (YYYY-MM-DD HH:MM, already Costa Rica time) fixes the clock for tests.
now=${HARNESS_NOW:-$(TZ=America/Costa_Rica date '+%Y-%m-%d %H:%M')}
day="${now:8:2}${now:5:2}${now:2:2}"
time="${now:11:5}"

# Specific token kinds first, so `assignment` never re-labels an already redacted value.
content=$(printf '%s' "$1" | perl -pe '
  s/-----BEGIN [A-Z ]*PRIVATE KEY-----.*?-----END [A-Z ]*PRIVATE KEY-----/[REDACTED:private-key]/g;
  s/-----BEGIN [A-Z ]*PRIVATE KEY-----.*/[REDACTED:private-key]/g;
  s/\bsk-ant-[A-Za-z0-9_-]{10,}/[REDACTED:anthropic-key]/g;
  s/\bsk-(?:proj-)?[A-Za-z0-9_-]{20,}/[REDACTED:openai-key]/g;
  s/\b(?:gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,})/[REDACTED:github-token]/g;
  s/\bxox[abpr]-[A-Za-z0-9-]{10,}/[REDACTED:slack-token]/g;
  s/\b(?:AKIA|ASIA)[0-9A-Z]{16}\b/[REDACTED:aws-key]/g;
  s/\b(Bearer\s+)(?!\[REDACTED)[A-Za-z0-9._~+\/=-]{8,}/$1\[REDACTED:bearer]/gi;
  s{\b([a-z][a-z0-9+.-]*://)[^/\s:@]+:[^/\s@]+@}{$1\[REDACTED:url-credentials]@}gi;
  s/\b(password|passwd|secret|token|api_key|apikey)(\s*[=:]\s*)(?!\[REDACTED)("[^"]*"|\x27[^\x27]*\x27|[^\s,;]+)/$1$2\[REDACTED:assignment]/gi;
')

line=$(printf '%s\t%s' "$time" "$content")
mkdir -p docs/memory
printf '%s\n' "$line" >> "docs/memory/$day.md"
printf '%s\n' "$line"
