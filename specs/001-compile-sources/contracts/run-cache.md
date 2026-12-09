# Contract: run cache files

Folder: `.cache/compile-sources/<YYYY-MM-DDTHHMM>/`. All files are JSON unless noted. Subagents read and write only the files named for them in [command.md](./command.md).

## `state.json`

```json
{
  "mode": "update",
  "run_time": "2026-12-08T14:30-06:00",
  "courses": ["estadistica"],
  "step": "plan",
  "fingerprints": { "estadistica/slides/02.pptx": { "size": 5120332, "last_change": "2026-11-30T09:00:00" } },
  "diff": { "estadistica": [ { "kind": "updated", "path": "slides/02.pptx" } ] }
}
```

`mode` is `update` or `rebuild`.

## extract

`extract/<course>/<rel>.txt` (text with position markers) and `extract/<course>/<rel>.meta.json`:

```json
{
  "path": "slides/02.pptx", "format": "pptx", "units": 34, "unit_name": "slide",
  "tokens": 18200, "view": [12, 13],
  "outline": [ { "title": "Regresión", "level": 1, "start": 1, "end": 15 } ]
}
```

## batches

`batches/<course>.json`:

```json
[
  { "id": "b01", "kind": "small", "files": ["notes.md", "lab1.ipynb"], "tokens": 41000 },
  { "id": "b02", "kind": "section", "file": "book.pdf", "start": 1, "end": 20, "title": "Cap. 1", "no_outline": false }
]
```

## proposals

`proposals/<course>/<batch>.json`, written by a reader:

```json
{
  "batch": "b02",
  "terms": [ { "es": "Sesgo", "en": "Bias", "definition": "…", "avoid": [], "area": "estadistica", "slug": "sesgo",
               "sources": [ { "path": "book.pdf", "pos": "page=12" } ] } ],
  "concepts": [ { "slug": "sesgo", "es": "Sesgo", "en": "Bias", "area": "estadistica", "existing": false,
                  "claims": [ { "section": "Definición", "text": "…", "sources": [ { "path": "book.pdf", "pos": "page=12" } ] } ],
                  "gaps": ["Casos de uso"] } ],
  "examples": [ { "name": "sesgo_varianza_polinomios", "concepts": ["sesgo"], "action": "nuevo",
                  "libraries": [], "derived_from": null, "outline": "…" } ],
  "discrepancies": [ { "slug": "…", "definition": "…", "kind": "scope", "sources": [ … ] } ],
  "references": [ { "slug": "…", "ref": "Hastie et al., ESL, cap. 7" } ]
}
```

A Derived Example candidate has `derived_from: "graded/<file>"` and an `outline` that names only the tested Concept. It contains no text from the graded file.

`proposals/<course>.grouped.json` (script) and `proposals/<course>.merged.json` (merger) have the same shape, with one entry per settled slug.

## `plan.json`

```json
{
  "summary": { "courses": ["estadistica"], "counts": { "Glosarios": 3, "Conceptos": 7 }, "suppressed": 2 },
  "items": [
    { "key": "glosario:estadistica:sesgo", "section": "Glosarios", "course": "estadistica",
      "label": "Sesgo (Bias)", "description": "…", "mode": "multi",
      "sources": [ { "path": "estadistica/book.pdf", "size": 1, "last_change": "…" } ],
      "depends_on": [] },
    { "key": "concepto:sesgo", "section": "Conceptos", "depends_on": ["glosario:estadistica:sesgo"] },
    { "key": "clash:estadistica:error", "section": "Glosarios", "mode": "single",
      "options": ["Error de predicción", "Error estándar", "Rechazar el término"], "recommended": 0 }
  ]
}
```

## `answers.json`

```json
{ "glosario:estadistica:sesgo": { "approved": true, "sources_fp": "…" },
  "clash:estadistica:error": { "choice": "Error de predicción", "sources_fp": "…" } }
```

`sources_fp` is `run-cache.sh fp` over the item's sources (see [scripts.md](./scripts.md#run-cachesh)). On resume an answer is reused only when this hash still matches.

## `written.json`

```json
[ { "key": "concepto:sesgo", "path": "concepts/sesgo.md" },
  { "key": "ejemplo:sesgo_varianza_polinomios", "path": "examples/sesgo_varianza_polinomios.ipynb", "failed": false } ]
```

## `report.md`

The report text from [command.md](./command.md#report-printed-spanish), built as the run goes.
