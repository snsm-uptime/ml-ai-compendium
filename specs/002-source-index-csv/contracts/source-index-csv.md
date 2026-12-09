# Contract: Source Index CSV

This contract replaces the `sources/<course>/index.md` section of `specs/001-compile-sources/contracts/vault-formats.md`. That section will point here.

## File

`compendium/sources/<course>/index.csv`, UTF-8, LF line endings, written only by `scripts/sources-sync.sh`.

```csv
path,extension,size,last_change
graded/hw1.pdf,pdf,182344,2026-09-14T21:03:11
"notes, week 1.md",md,812,2026-08-31T09:00:00
slides/01-intro.pptx,pptx,5120332,2026-08-30T10:12:00
```

Field rules are in [data-model.md](../data-model.md#source-index-compendiumsourcescourseindexcsv).

## Script behavior

| Function or script | Behavior |
|---|---|
| `read_index <course>` (`compile-common.sh`) | Prints `path<TAB>extension<TAB>size<TAB>last_change` sorted by path, the same as `list_files`. Reads `index.csv`; if it is absent, reads the legacy `index.md`; if both are absent, prints nothing. On a bad header or row it writes a message naming the file to stderr and exits 1. |
| `list_files <course>` | Additionally excludes the top-level `index.csv`. |
| `sources-sync.sh <course> <run-time>` | Unchanged, except that it writes `index.csv` and removes `index.md`. |
| `sources-sync.sh … --index-only` | Rewrites `index.csv` from the file system, removes `index.md`, and never touches `history.md`. |
| `sources-changed.sh`, `sources-diff.sh` | Output unchanged. They read through `read_index`. |

## Queries (for agents)

Extension, size and last change are always the last three fields, so these are exact even when a path is quoted:

```bash
awk -F, 'NR>1 && $(NF-2)=="pdf"' compendium/sources/<course>/index.csv      # by extension
awk -F, 'NR>1 && $NF > "2026-12-01"' compendium/sources/<course>/index.csv  # changed after a date
grep -F 'slides/01-intro.pptx,' compendium/sources/<course>/index.csv       # one unquoted path
```

For a path that needs quoting, parse with a CSV reader:

```bash
python3 -c 'import csv,sys; [print(r) for r in csv.DictReader(open(sys.argv[1])) if r["path"]==sys.argv[2]]' <index.csv> '<path>'
```

## Rebuild check

A Course is nonconforming when it has `index.md`, or when the first line of its `index.csv` is not `path,extension,size,last_change`. The rebuild fixes it with `sources-sync.sh <course> <run-time> --index-only`.
