"""Print every non-empty cell of an xlsx workbook as `S!A1 = value`, with `⟨formula⟩` when the cell has one.

Usage: xlsx_cells.py <file.xlsx>. Each sheet starts with a `<<sheet S>>` line.
"""

import sys

from openpyxl import load_workbook


def main(path: str) -> None:
    formulas = load_workbook(path, data_only=False, read_only=True)
    values = load_workbook(path, data_only=True, read_only=True)
    for ws_f in formulas.worksheets:
        ws_v = values[ws_f.title]
        print(f"<<sheet {ws_f.title}>>")
        for row_f, row_v in zip(ws_f.iter_rows(), ws_v.iter_rows()):
            for cell_f, cell_v in zip(row_f, row_v):
                raw = cell_f.value
                if raw is None or not hasattr(cell_f, "coordinate"):
                    continue
                coord = f"{ws_f.title}!{cell_f.coordinate}"
                if isinstance(raw, str) and raw.startswith("="):
                    value = cell_v.value
                    shown = "" if value is None else str(value)
                    print(f"{coord} = {shown} ⟨{raw}⟩")
                else:
                    print(f"{coord} = {raw}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: xlsx_cells.py <file.xlsx>")
    main(sys.argv[1])
