#!/usr/bin/env bash
# Check a JSON Canvas file before it is shown or saved.
# Errors (exit 1): invalid JSON, a node or edge missing a required field, a
# wrong node type or side/end/color value, a duplicate id, an edge pointing at
# a node that does not exist, or a `file` node that does not resolve under the
# vault (paths are relative to the vault root, as Obsidian stores them).
# Errors (exit 1) also cover a canvas saved in a folder named `canvas`: a canvas
# is a sibling of its source, in the folder named like it.
# Errors (exit 1) also cover staleness: `stale: <path>` for each `file` node
# whose Concept or Example was updated after the canvas's timestamp (from its
# file name, <slug>-YYYYMMDDHHMM.canvas). The canvas must be redrawn.
# Usage: canvas-check.sh <canvas-file> [vault-dir]   (default vault: compendium)
set -euo pipefail

canvas="${1:-}"
vault="${2:-compendium}"
[ -f "$canvas" ] || { echo "usage: canvas-check.sh <canvas-file> [vault-dir]" >&2; exit 2; }

# The validation runs in Python's stdlib; -I ignores the working directory and
# environment so nothing planted next to the canvas can change the result.
python3 -I - "$canvas" "$vault" <<'PY'
import json, os, re, sys

path, vault = sys.argv[1], sys.argv[2]
errors = []
def err(msg): errors.append(msg)

try:
    with open(path, encoding="utf-8") as f:
        data = json.load(f)
except (OSError, json.JSONDecodeError) as e:
    print(f"error: not valid JSON: {e}")
    sys.exit(1)

if not isinstance(data, dict):
    print("error: top level must be an object")
    sys.exit(1)

NODE_TYPES = {"text", "file", "link", "group"}
SIDES = {"top", "right", "bottom", "left"}
ENDS = {"none", "arrow"}
BG_STYLES = {"cover", "ratio", "repeat"}
PRESETS = {"1", "2", "3", "4", "5", "6"}
HEX = len("#RRGGBB")

def check_color(where, value):
    if value is None:
        return
    ok = isinstance(value, str) and (value in PRESETS or
        (len(value) == HEX and value.startswith("#") and all(c in "0123456789abcdefABCDEF" for c in value[1:])))
    if not ok:
        err(f"{where}: color must be \"1\"-\"6\" or a #RRGGBB hex, got {value!r}")

nodes = data.get("nodes", [])
edges = data.get("edges", [])
if not isinstance(nodes, list) or not isinstance(edges, list):
    print("error: nodes and edges must be arrays")
    sys.exit(1)

ids = set()
for i, n in enumerate(nodes):
    where = f"nodes[{i}]"
    if not isinstance(n, dict):
        err(f"{where}: not an object"); continue
    nid = n.get("id")
    if not isinstance(nid, str) or not nid:
        err(f"{where}: missing id")
    elif nid in ids:
        err(f"{where}: duplicate id {nid}")
    else:
        ids.add(nid)
        where = f"node {nid}"
    for key in ("x", "y", "width", "height"):
        if not isinstance(n.get(key), int) or isinstance(n.get(key), bool):
            err(f"{where}: {key} must be an integer")
    t = n.get("type")
    if t not in NODE_TYPES:
        err(f"{where}: type must be one of {sorted(NODE_TYPES)}, got {t!r}"); continue
    check_color(where, n.get("color"))
    if t == "text":
        if not isinstance(n.get("text"), str) or not n["text"].strip():
            err(f"{where}: text node needs non-empty text")
    elif t == "file":
        f = n.get("file")
        if not isinstance(f, str) or not f:
            err(f"{where}: file node needs a file path")
        elif not os.path.isfile(os.path.join(vault, f)):
            err(f"{where}: file does not resolve under {vault}: {f}")
        sub = n.get("subpath")
        if sub is not None and not (isinstance(sub, str) and sub.startswith("#")):
            err(f"{where}: subpath must start with #")
    elif t == "link":
        if not isinstance(n.get("url"), str) or not n["url"]:
            err(f"{where}: link node needs a url")
    elif t == "group":
        style = n.get("backgroundStyle")
        if style is not None and style not in BG_STYLES:
            err(f"{where}: backgroundStyle must be one of {sorted(BG_STYLES)}")

edge_ids = set()
for i, e in enumerate(edges):
    where = f"edges[{i}]"
    if not isinstance(e, dict):
        err(f"{where}: not an object"); continue
    eid = e.get("id")
    if not isinstance(eid, str) or not eid:
        err(f"{where}: missing id")
    elif eid in edge_ids:
        err(f"{where}: duplicate id {eid}")
    else:
        edge_ids.add(eid)
        where = f"edge {eid}"
    for end in ("fromNode", "toNode"):
        ref = e.get(end)
        if ref not in ids:
            err(f"{where}: {end} is not a node id: {ref!r}")
    for side in ("fromSide", "toSide"):
        if e.get(side) is not None and e[side] not in SIDES:
            err(f"{where}: {side} must be one of {sorted(SIDES)}")
    for end in ("fromEnd", "toEnd"):
        if e.get(end) is not None and e[end] not in ENDS:
            err(f"{where}: {end} must be one of {sorted(ENDS)}")
    check_color(where, e.get("color"))

# Placement: a canvas sits beside its source, never in a shared canvas/ folder.
if os.path.basename(os.path.dirname(os.path.abspath(path))) == "canvas":
    err("canvas is in a folder named canvas: save it in the folder named like its source, beside the source")

# Staleness: a canvas is named <slug>-YYYYMMDDHHMM.canvas, the Costa Rica time
# it was drawn. Each `file` node that points at a Concept or Example updated
# after that time is stale; the canvas then needs redrawing.
stamp = re.search(r"-(\d{12})\.canvas$", os.path.basename(path))
if stamp:
    for n in nodes if isinstance(nodes, list) else []:
        if not isinstance(n, dict) or n.get("type") != "file" or not isinstance(n.get("file"), str):
            continue
        target = os.path.join(vault, n["file"])
        if not os.path.isfile(target):
            continue
        with open(target, encoding="utf-8") as f:
            text = f.read()
        m = re.search(r"^updated: *(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})", text, re.M)
        if m and "".join(m.groups()) > stamp.group(1):
            err(f"stale: {n['file']} updated {m.group(0)[len('updated: '):]} after this canvas was drawn; redraw it")

for msg in errors:
    print(f"error: {msg}")
print(f"ok: {len(nodes)} nodes, {len(edges)} edges" if not errors else f"{len(errors)} error(s)")
sys.exit(1 if errors else 0)
PY
