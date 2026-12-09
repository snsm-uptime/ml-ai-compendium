"""Check that a rebuild changed only structure (research R12).

Usage: rebuild_compare.py <before> <after>
- Concept (.md with front matter): claims (paragraphs or bullets carrying a footnote
  reference, with each reference replaced by its footnote text), footnote targets and
  Historial bullets (`- YYYY-MM-DD: …`) must match as multisets. The after file may add one
  Historial bullet containing `Formato actualizado (`.
- Notebook (.ipynb): markdown text (heading lines aside) and code lines must match as multisets.
- Glossary (.md otherwise): entry blocks (from a `**Term**` line to the next blank line) must match.
Prints each difference and exits 1 if there is any.
"""

import collections
import json
import re
import sys

FN_DEF = re.compile(r"^\[\^([^\]]+)\]:\s*(.*)$")
FN_REF = re.compile(r"\[\^([^\]]+)\](?!:)")
HIST = re.compile(r"^- \d{4}-\d{2}-\d{2}:")
NEW_BULLET = "Formato actualizado ("


def norm(s):
    return " ".join(s.split())


def concept_parts(text):
    lines = text.split("\n")
    if lines and lines[0] == "---":
        try:
            end = lines.index("---", 1)
            lines = lines[end + 1 :]
        except ValueError:
            pass
    notes, body = {}, []
    for ln in lines:
        m = FN_DEF.match(ln)
        if m:
            notes[m.group(1)] = norm(m.group(2))
        else:
            body.append(ln)
    hist, blocks, cur = [], [], []

    def close():
        if cur:
            blocks.append(" ".join(cur))
            cur.clear()

    for ln in body:
        s = ln.strip()
        if s.startswith(">"):
            s = s.lstrip(">").strip()
        if HIST.match(s):
            close()
            hist.append(norm(s))
            continue
        if not s or s.startswith("#") or s.startswith("[!"):
            close()
            continue
        if re.match(r"^([-*+]|\d+\.)\s", s):
            close()
            cur.append(s)
            close()
            continue
        cur.append(s)
    close()
    claims = []
    for b in blocks:
        if FN_REF.search(b):
            claims.append(norm(FN_REF.sub(lambda m: "⟦" + notes.get(m.group(1), "?" + m.group(1)) + "⟧", b)))
    return {"claim": claims, "footnote": list(notes.values()), "historial": hist}


def notebook_parts(text):
    nb = json.loads(text)
    md, code = [], []
    for c in nb.get("cells", []):
        src = c.get("source", "")
        src = "".join(src) if isinstance(src, list) else src
        for ln in src.split("\n"):
            s = norm(ln)
            if not s:
                continue
            if c.get("cell_type") == "markdown":
                if not s.startswith("#"):
                    md.append(s)
            elif c.get("cell_type") == "code":
                code.append(s)
    return {"markdown": md, "code": code}


def glossary_parts(text):
    entries, cur = [], []
    for ln in text.split("\n"):
        s = ln.strip()
        if s.startswith("**") and not cur:
            cur.append(norm(s))
        elif cur and s:
            cur.append(norm(s))
        elif cur:
            entries.append(" / ".join(cur))
            cur = []
    if cur:
        entries.append(" / ".join(cur))
    return {"entry": entries}


def parts(path):
    text = open(path, encoding="utf-8").read()
    if path.endswith(".ipynb"):
        return notebook_parts(text)
    if text.startswith("---\n") and "[!abstract]" in text:
        return concept_parts(text)
    return glossary_parts(text)


def main(before, after):
    a, b = parts(before), parts(after)
    diffs = []
    for kind in a:
        ca, cb = collections.Counter(a[kind]), collections.Counter(b.get(kind, []))
        removed = ca - cb
        added = cb - ca
        if kind == "historial":
            new = [x for x in added.elements() if NEW_BULLET in x]
            if len(new) == 1:
                added[new[0]] -= 1
                added = +added
        for x in sorted(removed.elements()):
            diffs.append(f"{kind} removed or changed: {x}")
        for x in sorted(added.elements()):
            diffs.append(f"{kind} added or changed: {x}")
    for d in diffs:
        print(d)
    sys.exit(1 if diffs else 0)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: rebuild_compare.py <before> <after>")
    main(sys.argv[1], sys.argv[2])
