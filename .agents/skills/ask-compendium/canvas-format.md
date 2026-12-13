# Canvas format

A visual answer is a JSON Canvas file ([jsoncanvas spec 1.0](https://github.com/obsidianmd/jsoncanvas), opened by Obsidian's Canvas core plugin, see [help](https://obsidian.md/help/plugins/canvas)). Save it as `compendium/qna/<slug>/<slug>-<YYYYMMDDHHMM>.canvas`, with the QNA's slug and the drawing time, and check it with `canvas-check.sh` before showing it. A canvas always lives in the folder named like its source, beside it, and never in a shared `compendium/canvas/` folder: when the folder does not exist, create it, move the source into it, then write the canvas next to it. Never overwrite a canvas: a new drawing gets a new timestamp. The vault root is `compendium/`, so `file` paths are written relative to it: `concepts/bagging.md`, `examples/regresion-lineal.ipynb`.

## Shape

```json
{
  "nodes": [
    {"id": "bagging", "type": "file", "file": "concepts/bagging.md", "x": 0, "y": 0, "width": 320, "height": 120, "color": "4"},
    {"id": "varianza", "type": "text", "text": "**Varianza**\nPromediar modelos correlacionados reduce la varianza.", "x": 400, "y": 0, "width": 320, "height": 140}
  ],
  "edges": [
    {"id": "e1", "fromNode": "varianza", "toNode": "bagging", "fromSide": "right", "toSide": "left", "toEnd": "arrow", "label": "explica"}
  ]
}
```

- `nodes` and `edges` are arrays. `id` is unique within its array (short kebab-case, as above). Node order is z-order: the first node is drawn underneath the rest, so put groups first.
- Coordinates are pixels, integers. `x`/`y` is the top-left corner; y grows downward. Leave 60–80 px between nodes and round to multiples of 20.
- Every edge names `fromNode` and `toNode` by node `id`. `fromSide`/`toSide` are `top`, `right`, `bottom` or `left`.
- `toEnd` defaults to `arrow`, `fromEnd` to `none`. Use `arrow` on the end pointing at the dependency or the consequence, so the direction reads the way the answer does.
- `color` is `"1"` red, `"2"` orange, `"3"` yellow, `"4"` green, `"5"` cyan, `"6"` purple, or a `#RRGGBB` hex. Colour encodes one thing per canvas: for example, the shape of the question (direct, summary, relation) or the course. Do not use colour decoratively.

## Node types

- **text**: an explanation, a definition, a formula, a numbered step. Markdown works inside `text`. Keep it under about 40 words per node; if it runs longer, split it into two nodes.
- **file**: a Concept or Example from the vault. Always prefer it over retyping the Concept's content, so the diagram links back to the source the owner can open. Use `subpath` (starting with `#`) to point to a heading in the file, such as `"#Discrepancias"`.
- **link**: an external reference, used only for a `⚠️ Fuente externa` claim, with its `url`.
- **group**: a labelled box around nodes that belong to one area, for example a course or a family of methods. Give it a `label`, and place it before the nodes it contains.

## Layout by question shape

- **direct**: a short explanation chain of two to four text nodes, left to right, each feeding the next. For a plain definition, a single text node with the formula is enough, and a canvas may not be needed at all.
- **summary**: one group per area. Inside each group, the Concepts in prerequisite order from top to bottom, with `file` nodes for the Concepts and an edge from each prerequisite to the Concepts that depend on it.
- **relation**: the path from the step-4 walk as a left-to-right chain. Put each shared Concept in its own `file` node, and put the agreements and differences in text nodes below the chain, linked by edges.

## Data

Canvas cannot plot. For a comparison of numbers from an Example, use a table in a text node, or a `file` node pointing to an image already in `compendium/assets/` (for example `assets/data/<figure>.png`). Only the numbers stored in the Example's outputs may appear in a node; quote them as they are.

## Checking

Run `canvas-check.sh <file>` until it prints `ok:`. It rejects invalid JSON, duplicate ids, edges to missing nodes, bad colour, sides or ends, and `file` nodes that do not resolve under `compendium/`.
