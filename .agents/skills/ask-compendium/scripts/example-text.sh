#!/usr/bin/env bash
# Print an Example notebook as plain text: markdown cells, code cells and
# their text outputs (images replaced by a marker, long outputs truncated).
# Usage: example-text.sh <notebook.ipynb>
set -euo pipefail

nb="${1:-}"
[ -f "$nb" ] || { echo "usage: example-text.sh <notebook.ipynb>" >&2; exit 2; }

jq -r '
  def text: if type == "array" then join("") else . end;
  def clip: if length > 1500 then .[0:1500] + "\n…[truncated]" else . end;
  .cells | to_entries[] |
  "## [cell \(.key)] \(.value.cell_type)\n" +
  (.value.source | text) +
  ( if .value.cell_type == "code" then
      ( [ .value.outputs[]? |
          if .text then (.text | text | clip)
          elif .data["text/plain"] and (.data["image/png"] | not) then (.data["text/plain"] | text | clip)
          elif .data["image/png"] then "[image]"
          elif .ename then "\(.ename): \(.evalue)"
          else empty end ] | join("\n") ) as $out
      | if $out == "" then "" else "\n--- output ---\n" + $out end
    else "" end ) + "\n"
' "$nb"
