"""Group reader proposals of one Course by slug, then by English name.

Usage: candidates_group.py <proposals-dir> <out.json>
Two candidates fall in one group when they share a slug or an English name that matches
case-insensitively with accents removed. Each group keeps the first candidate's fields
(batches in file-name order), the union of its sources, and every candidate under
`candidates`. Examples, discrepancies and references are concatenated, each tagged with its batch.
"""

import json
import pathlib
import sys
import unicodedata


def norm(name):
    if not name:
        return None
    s = unicodedata.normalize("NFKD", str(name))
    s = "".join(c for c in s if not unicodedata.combining(c))
    return " ".join(s.casefold().split())


def group(cands):
    parent = list(range(len(cands)))

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    seen = {}
    for i, c in enumerate(cands):
        for key in (("slug", c.get("slug")), ("en", norm(c.get("en")))):
            if key[1] is None:
                continue
            if key in seen:
                a, b = find(seen[key]), find(i)
                if a != b:
                    parent[max(a, b)] = min(a, b)
            else:
                seen[key] = i
    groups = {}
    for i in range(len(cands)):
        groups.setdefault(find(i), []).append(cands[i])
    out = []
    for members in groups.values():
        entry = {k: v for k, v in members[0].items() if k != "batch"}
        sources, seen_src = [], set()
        for m in members:
            for s in m.get("sources") or []:
                k = json.dumps(s, sort_keys=True)
                if k not in seen_src:
                    seen_src.add(k)
                    sources.append(s)
            for claim in m.get("claims") or []:
                for s in claim.get("sources") or []:
                    k = json.dumps(s, sort_keys=True)
                    if k not in seen_src:
                        seen_src.add(k)
                        sources.append(s)
        entry["sources"] = sources
        entry["candidates"] = members
        out.append(entry)
    return out


def main(proposals_dir: str, out_path: str) -> None:
    terms, concepts, rest = [], [], {"examples": [], "discrepancies": [], "references": []}
    root = pathlib.Path(proposals_dir)
    files = sorted(root.glob("*.json"), key=lambda p: p.name.encode()) if root.is_dir() else []
    for f in files:
        data = json.loads(f.read_text(encoding="utf-8"))
        batch = data.get("batch") or f.stem
        for t in data.get("terms") or []:
            terms.append({**t, "batch": batch})
        for c in data.get("concepts") or []:
            concepts.append({**c, "batch": batch})
        for k in rest:
            for item in data.get(k) or []:
                rest[k].append({**item, "batch": batch})
    out = {"batch": "grouped", "terms": group(terms), "concepts": group(concepts), **rest}
    pathlib.Path(out_path).write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: candidates_group.py <proposals-dir> <out.json>")
    main(sys.argv[1], sys.argv[2])
