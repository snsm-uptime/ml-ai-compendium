"""Split a Course's extracted files into reading batches (research R6).

Usage: reading_batches.py <extract-dir> <out.json>. Prints the number of batches.

- Token estimate per file: `tokens` from its .meta.json (characters / 4 + 3000 per view unit).
  When `unit_tokens` is present it gives the estimate per unit; otherwise tokens are spread evenly.
- Files of at most LIMIT tokens are packed in path order into `small` batches of at most LIMIT.
- A larger file is split by its outline (top level first, then one level deeper), then into
  fixed ranges of RANGE units (RANGE_LINES for line-based files). Consecutive sections of one
  file are packed together up to LIMIT. A file with no outline gets fixed ranges and
  `no_outline: true`.
"""

import json
import pathlib
import sys

LIMIT = 60_000
VIEW_TOKENS = 3_000
RANGE = 20
RANGE_LINES = 1_000


def unit_costs(meta):
    units = max(int(meta.get("units") or 0), 1)
    per = meta.get("unit_tokens")
    if not per or len(per) != units:
        view_total = VIEW_TOKENS * len(meta.get("view") or [])
        text = max(int(meta.get("tokens") or 0) - view_total, 0)
        per = [text / units] * units
    per = list(per)
    for v in meta.get("view") or []:
        if 1 <= v <= units:
            per[v - 1] += VIEW_TOKENS
    return per


def cost(per, start, end):
    return round(sum(per[start - 1 : end]))


def fixed(start, end, size, title):
    out = []
    s = start
    while s <= end:
        e = min(s + size - 1, end)
        out.append({"start": s, "end": e, "title": title, "fixed": True})
        s = e + 1
    return out


def sections_at(outline, level, start, end):
    """Sections of the entries at `level` inside [start, end]; a gap before the first is untitled."""
    starts = sorted({o["start"]: o["title"] for o in outline if o["level"] == level and start <= o["start"] <= end}.items())
    if not starts:
        return []
    out = []
    if starts[0][0] > start:
        out.append({"start": start, "end": starts[0][0] - 1, "title": None})
    for i, (s, title) in enumerate(starts):
        e = starts[i + 1][0] - 1 if i + 1 < len(starts) else end
        out.append({"start": s, "end": e, "title": title})
    return out


def split(outline, per, depth, level, start, end, size, title):
    """Split [start, end] by the outline at `level`, one level deeper at most, then fixed ranges."""
    if cost(per, start, end) <= LIMIT or start == end:
        return [{"start": start, "end": end, "title": title}]
    if depth < 2:
        secs = sections_at(outline, level, start, end)
        if len(secs) == 1:
            return split(outline, per, depth + 1, level + 1, start, end, size, secs[0]["title"] or title)
        if secs:
            out = []
            for s in secs:
                out += split(outline, per, depth + 1, level + 1, s["start"], s["end"], size, s["title"] or title)
            return out
    return fixed(start, end, size, title)


def pack_sections(secs, per):
    """Join consecutive outline sections of one file while they fit in LIMIT (never fixed ranges)."""
    out = []
    for s in secs:
        if out and not out[-1].get("fixed") and not s.get("fixed") and cost(per, out[-1]["start"], s["end"]) <= LIMIT:
            out[-1]["end"] = s["end"]
            if out[-1]["title"] and s["title"] and s["title"] != out[-1]["title"]:
                out[-1]["title"] = f'{out[-1]["title"]} … {s["title"]}'
            out[-1]["title"] = out[-1]["title"] or s["title"]
        else:
            out.append(dict(s))
    return out


def main(extract_dir: str, out_path: str) -> None:
    root = pathlib.Path(extract_dir)
    metas = []
    if root.is_dir():
        for f in sorted(root.rglob("*.meta.json"), key=lambda p: p.relative_to(root).as_posix().encode()):
            metas.append(json.loads(f.read_text(encoding="utf-8")))
    metas.sort(key=lambda m: m["path"].encode())

    batches = []
    small, small_tokens = [], 0

    def flush():
        nonlocal small, small_tokens
        if small:
            batches.append({"kind": "small", "files": small, "tokens": small_tokens})
        small, small_tokens = [], 0

    large = []
    for m in metas:
        t = int(m.get("tokens") or 0)
        if t <= LIMIT:
            if small and small_tokens + t > LIMIT:
                flush()
            small.append(m["path"])
            small_tokens += t
        else:
            large.append(m)
    flush()

    for m in large:
        units = max(int(m.get("units") or 0), 1)
        per = unit_costs(m)
        size = RANGE_LINES if m.get("unit_name") == "line" else RANGE
        outline = m.get("outline") or []
        no_outline = not outline
        if no_outline:
            secs = fixed(1, units, size, None)
        else:
            top = min(o["level"] for o in outline)
            secs = pack_sections(split(outline, per, 0, top, 1, units, size, None), per)
        for s in secs:
            batches.append(
                {
                    "kind": "section",
                    "file": m["path"],
                    "start": s["start"],
                    "end": s["end"],
                    "title": s["title"],
                    "no_outline": no_outline,
                    "tokens": cost(per, s["start"], s["end"]),
                }
            )

    for i, b in enumerate(batches, start=1):
        b_id = {"id": f"b{i:02d}"}
        b_id.update(b)
        batches[i - 1] = b_id

    pathlib.Path(out_path).parent.mkdir(parents=True, exist_ok=True)
    pathlib.Path(out_path).write_text(json.dumps(batches, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(len(batches))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: reading_batches.py <extract-dir> <out.json>")
    main(sys.argv[1], sys.argv[2])
