"""Compare a graded extract with a notebook under the Derived Example distance rules (research R12).

Usage: derived_check.py <graded-extract.txt> <notebook.ipynb>
Reports, one per line:
- identifier: a code-like name of 4+ characters (holds `_`, a digit or an inner capital) found in both;
- number: a number with 3+ significant digits found in both;
- words: a run of 8+ consecutive words found in both.
Exits 1 if anything is reported.
"""

import json
import re
import sys

IDENT = re.compile(r"[A-Za-z_][A-Za-z0-9_]{3,}")
NUMBER = re.compile(r"(?<![\w.])\d+(?:\.\d+)?(?![\w.])|(?<![\w])\.\d+")
WORD = re.compile(r"[^\W\d_]+", re.UNICODE)
MARKER = re.compile(r"^<<(page|slide|sheet|cell|line) [^>]*>>$", re.MULTILINE)


def code_like(tok):
    return "_" in tok.strip("_") or any(c.isdigit() for c in tok) or any(c.isupper() for c in tok[1:])


def idents(text):
    return {t for t in IDENT.findall(text) if code_like(t)}


def sig(num):
    digits = num.replace(".", "").lstrip("0")
    if "." not in num:
        digits = digits.rstrip("0")
    return len(digits)


def numbers(text):
    out = set()
    for n in NUMBER.findall(text):
        if sig(n) >= 3:
            out.add(n.rstrip("0").rstrip(".") if "." in n else n)
    return out


def ngrams(text, n=8):
    words = [w.casefold() for w in WORD.findall(text)]
    return {tuple(words[i : i + n]) for i in range(len(words) - n + 1)}


def main(extract, notebook):
    graded = MARKER.sub("", open(extract, encoding="utf-8").read())
    nb = json.load(open(notebook, encoding="utf-8"))
    cells = []
    for c in nb.get("cells", []):
        if c.get("cell_type") in ("markdown", "code"):
            src = c.get("source", "")
            cells.append("".join(src) if isinstance(src, list) else src)
    text = "\n".join(cells)
    found = []
    found += [f"identifier: {t}" for t in sorted(idents(graded) & idents(text))]
    found += [f"number: {n}" for n in sorted(numbers(graded) & numbers(text))]
    found += [f"words: {' '.join(g)}" for g in sorted(ngrams(graded) & ngrams(text))]
    for f in found:
        print(f)
    sys.exit(1 if found else 0)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: derived_check.py <graded-extract.txt> <notebook.ipynb>")
    main(sys.argv[1], sys.argv[2])
