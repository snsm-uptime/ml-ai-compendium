#!/usr/bin/env bash
# Check the tools that the changed Source Material needs (research R3). Never installs anything.
# Usage: compile-preflight.sh <course>… | compile-preflight.sh --examples
# Prints one `missing: <tool> (needed for .<ext>)` block per missing tool, with its
# install command, and exits 3 if anything is missing.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -ge 1 ] || die 2 "usage: compile-preflight.sh <course>… | --examples"

declare -A need_for=()     # tool or group:<g> -> space-separated ".ext" list
declare -A group_mods=()   # group -> space-separated modules

need() { # need <ext> <tool>…
  local ext=$1 t
  shift
  for t in "$@"; do
    case " ${need_for[$t]:-} " in *" $ext "*) ;; *) need_for[$t]="${need_for[$t]:+${need_for[$t]} }$ext" ;; esac
  done
}
need_group() { # need_group <ext> <group> <module>…
  local ext=$1 g=$2 m
  shift 2
  need "$ext" "group:$g"
  for m in "$@"; do
    case " ${group_mods[$g]:-} " in *" $m "*) ;; *) group_mods[$g]="${group_mods[$g]:+${group_mods[$g]} }$m" ;; esac
  done
}

if [ "$1" = --examples ]; then
  [ "$#" -eq 1 ] || die 2 "--examples takes no Course"
  need_group "ipynb" examples nbconvert ipykernel numpy matplotlib
else
  exts=""
  for a in "$@"; do
    case $a in -*) die 2 "unknown flag: $a" ;; esac
    course=$(resolve_course "$a")
    exts+=$("$SCRIPTS_DIR/sources-diff.sh" "$course" --json | jq -r '.[] | select(.kind != "removed") | .extension')$'\n'
  done
  while IFS= read -r ext; do
    case $ext in
      pdf) need .pdf pdftotext pdfinfo pdftoppm; need_group .pdf compile pypdf ;;
      docx) need .docx pandoc ;;
      xlsx) need_group .xlsx compile openpyxl ;;
      pptx) need_group .pptx compile markitdown pptx ;;
      ppt) need .ppt soffice pdftotext pdfinfo pdftoppm; need_group .ppt compile pypdf ;;
      ipynb) need .ipynb jq ;;
    esac
  done < <(printf '%s' "$exts" | LC_ALL=C sort -u)
fi

install_for() {
  case $1 in
    pdftotext | pdfinfo | pdftoppm) echo "sudo apt install poppler-utils" ;;
    pandoc) echo "sudo apt install pandoc" ;;
    soffice) echo "sudo apt install libreoffice-impress" ;;
    jq) echo "sudo apt install jq" ;;
    uv) echo "curl -LsSf https://astral.sh/uv/install.sh | sh" ;;
    group:*) echo "uv sync --group ${1#group:}" ;;
  esac
}

missing=0
report() { # report <name> <exts> <install>
  printf 'missing: %s (needed for %s)\n  %s\n' "$1" "${2// /, }" "$3"
  missing=1
}

for key in $(printf '%s\n' "${!need_for[@]}" | LC_ALL=C sort); do
  exts=${need_for[$key]}
  case $key in
    group:*)
      g=${key#group:}
      if ! command -v uv >/dev/null 2>&1; then
        report uv "$exts" "$(install_for uv)"
        continue
      fi
      read -ra mods <<<"${group_mods[$g]}"
      imports=$(printf 'import %s; ' "${mods[@]}")
      uv run --no-sync --group "$g" python -c "$imports" >/dev/null 2>&1 ||
        report "uv group $g" "$exts" "$(install_for "$key")"
      ;;
    *)
      command -v "$key" >/dev/null 2>&1 || report "$key" "$exts" "$(install_for "$key")"
      ;;
  esac
done

[ "$missing" -eq 0 ] || exit 3
