#!/usr/bin/env python3
"""Write a Jupyter notebook (nbformat 4) from a JSON list of cells.

Usage: make_notebook.py <cells.json> <output.ipynb>

cells.json is a list of objects, in notebook order:
  {"type": "markdown", "source": "# Título\\n\\ntexto"}
  {"type": "code", "source": "import numpy as np\\nprint(1)"}

Each source is one string; it is split into nbformat's line list for you.
Stdlib only. The notebook is empty of outputs; run it with nbconvert to fill them.
"""

import json
import sys
from pathlib import Path


def to_lines(source):
    return source.splitlines(keepends=True)


def build(cells):
    nb_cells = []
    for i, cell in enumerate(cells):
        kind = cell.get("type")
        if kind not in ("markdown", "code"):
            sys.exit(f"make_notebook.py: cell {i} has type {kind!r}; use 'markdown' or 'code'")
        common = {"cell_type": kind, "metadata": {}, "source": to_lines(cell["source"])}
        if kind == "code":
            common.update({"execution_count": None, "outputs": []})
        nb_cells.append(common)

    return {
        "cells": nb_cells,
        "metadata": {
            "kernelspec": {"display_name": "Python 3", "language": "python", "name": "python3"},
            "language_info": {"name": "python"},
        },
        "nbformat": 4,
        "nbformat_minor": 5,
    }


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    cells_path, out_path = Path(sys.argv[1]), Path(sys.argv[2])
    cells = json.loads(cells_path.read_text(encoding="utf-8"))
    if not isinstance(cells, list) or not cells:
        sys.exit("make_notebook.py: cells.json must hold a non-empty list")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(build(cells), ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(f"wrote {out_path} ({len(cells)} cells)")


if __name__ == "__main__":
    main()
