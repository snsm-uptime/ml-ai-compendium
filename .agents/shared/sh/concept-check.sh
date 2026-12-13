#!/usr/bin/env bash
# Check Concept files against the vault format (contracts/vault-formats.md, research R12).
# Usage: concept-check.sh <concept.md>…
# Prints one `file:line: problem` per finding and exits 1 if there is any.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"
export LC_ALL=C.UTF-8

[ "$#" -ge 1 ] || die 2 "usage: concept-check.sh <concept.md>…"

found=0
for f in "$@"; do
  [ -f "$f" ] || { echo "$f:0: no such file"; found=1; continue; }
  out=$(awk -v file="$f" -v vault="$VAULT" '
    function problem(line, msg) { printf "%s:%d: %s\n", file, line, msg; bad = 1 }
    function exists(p) { return (system("test -e \"" p "\"") == 0) }
    function target_ok(t,   base) {
      base = t; sub(/#.*/, "", base); sub(/\|.*/, "", base)
      gsub(/^[ \t]+|[ \t]+$/, "", base)
      return exists(vault "/" base) || exists(vault "/" base ".md")
    }
    BEGIN {
      order[1] = "Intuición"; order[2] = "Formalización"; order[3] = "Notación"; order[4] = "Discrepancias"
      order[5] = "Casos de uso"; order[6] = "Ejemplos"; order[7] = "Relacionados"; order[8] = "Historial"
      for (i = 1; i <= 8; i++) rank[order[i]] = i
      claimsec["Definición"] = 1; claimsec["Intuición"] = 1; claimsec["Formalización"] = 1
      claimsec["Discrepancias"] = 1; claimsec["Casos de uso"] = 1
      tsre = "^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]-06:00$"
    }
    NR == 1 { if ($0 != "---") { problem(1, "missing front matter"); fm = 2 } else { fm = 1; next } }
    fm == 1 {
      if ($0 == "---") { fm = 2; fmend = NR
        n = split("aliases courses tags dependencies links created updated", keys, " ")
        for (i = 1; i <= n; i++) if (!(keys[i] in fmk)) problem(NR, "front matter key missing: " keys[i])
        next }
      if (match($0, /^[A-Za-z_]+:/)) {
        k = substr($0, 1, RLENGTH - 1); v = substr($0, RLENGTH + 1); gsub(/^[ \t]+|[ \t]+$/, "", v)
        fmk[k] = NR
        if ((k == "created" || k == "updated") && v !~ tsre) problem(NR, k " must be YYYY-MM-DDTHH:MM-06:00: " v)
        if (k == "tags" && v ~ /(^|[[, ])deleted-source([], ]|$)/) deltag = 1
      }
      next
    }
    /^```/ { fence = !fence }
    fence { next }
    # Footnote definitions
    /^\[\^[^]]+\]:/ {
      closepara()
      label = $0; sub(/^\[\^/, "", label); sub(/\].*/, "", label)
      defs[label] = NR
      body = $0; sub(/^\[\^[^]]+\]:[ \t]*/, "", body)
      if (body ~ /\(eliminada\)/) { deleted = 1; next }
      if (body ~ /Fuente externa \(no provista por el dueño\):/) next
      if (body ~ /^Referencia oficial:/) next
      nl = 0; rest = body
      while (match(rest, /\[\[[^]]+\]\]/)) {
        t = substr(rest, RSTART + 2, RLENGTH - 4); nl++
        if (!target_ok(t)) problem(NR, "footnote [^" label "] links to a missing vault file: " t)
        rest = substr(rest, RSTART + RLENGTH)
      }
      if (nl == 0) problem(NR, "footnote [^" label "] has no vault link, (eliminada) mark or External Source disclaimer")
      next
    }
    !h1 && /^# / { h1 = NR; next }
    h1 && !summary && !defn && /^> / && $0 !~ /^> \[!abstract\]/ { summary = NR; next }
    /^> \[!abstract\] Definición/ { defn = NR; section = "Definición"; if (!summary) problem(NR, "missing > summary line before the Definición"); next }
    /^## / {
      closepara()
      name = substr($0, 4); gsub(/[ \t]+$/, "", name)
      if (!(name in rank)) { problem(NR, "unknown section: " name); section = name; next }
      if (rank[name] <= last) problem(NR, "section out of order: " name)
      last = rank[name]; seen[name] = NR; section = name; para = 0
      if (!defn) problem(NR, "missing > [!abstract] Definición before " name)
      next
    }
    /^### / { next }
    {
      # Claims: paragraphs and bullets in claim sections must carry a footnote reference.
      line = $0
      if (section == "Definición") { if (line !~ /^>/) { closepara(); section = "" } else { sub(/^>[ \t]?/, "", line) } }
      if (!(section in claimsec)) { blank = 1; next }
      if (line ~ /^[ \t]*$/) { closepara(); next }
      if (line ~ /^\$\$/) { math = !math; if (line ~ /^\$\$.*\$\$[ \t]*$/ && length(line) > 2) math = !math; next }
      if (math || line ~ /^\|/ || line ~ /^!\[\[/ || line ~ /^<!--/) next
      if (line ~ /^[ \t]*([-*+]|[0-9]+\.)[ \t]/) { closepara(); pstart = NR; pref = (line ~ /\[\^[^]]+\]/); closepara(); next }
      if (!pstart) { pstart = NR; pref = 0 }
      if (line ~ /\[\^[^]]+\]/) pref = 1
      next
    }
    function closepara() { if (pstart && !pref) problem(pstart, "claim with no footnote"); pstart = 0; pref = 0 }
    END {
      closepara()
      if (!h1) problem(NR, "missing # title")
      if (!defn) problem(NR, "missing > [!abstract] Definición")
      for (i = 1; i <= 8; i++) if (order[i] != "Discrepancias" && !(order[i] in seen)) problem(NR, "missing section: ## " order[i])
      if (deleted && !deltag) problem(fmend, "tags must include deleted-source while a cited file is (eliminada)")
      exit bad
    }' "$f")  || true
  if [ -n "$out" ]; then
    printf '%s\n' "$out"
    found=1
  fi
done
exit "$found"
