"""Print a PDF's bookmark outline as JSON: [{"title", "level", "start", "end"}], 1-based pages.

`end` is the next same-or-higher entry's start - 1, or the last page. Prints [] when there is none.
Usage: pdf_outline.py <file.pdf>
"""

import json
import sys

from pypdf import PdfReader


def walk(reader, items, level, out):
    for item in items:
        if isinstance(item, list):
            walk(reader, item, level + 1, out)
            continue
        try:
            page = reader.get_destination_page_number(item) + 1
        except Exception:
            continue
        out.append({"title": str(item.title).strip(), "level": level, "start": page})


def main(path: str) -> None:
    try:
        reader = PdfReader(path)
        pages = len(reader.pages)
        entries = []
        walk(reader, reader.outline, 1, entries)
    except Exception:
        print("[]")
        return
    for i, e in enumerate(entries):
        end = pages
        for nxt in entries[i + 1 :]:
            if nxt["level"] <= e["level"]:
                end = max(e["start"], nxt["start"] - 1)
                break
        e["end"] = end
    print(json.dumps(entries, ensure_ascii=False))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: pdf_outline.py <file.pdf>")
    main(sys.argv[1])
