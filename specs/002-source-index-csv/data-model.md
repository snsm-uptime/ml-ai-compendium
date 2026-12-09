# Data Model: Source Index as CSV

## Source Index (`compendium/sources/<course>/index.csv`)

One file per Course at the top of its folder. It is written only by `scripts/sources-sync.sh`.

| Field | Type | Rule |
|---|---|---|
| `path` | text | Path relative to the Course folder, `/`-separated. Quoted only when it contains `,`, `"` or leading or trailing whitespace; inner `"` doubled. Unique. |
| `extension` | text | Lowercase text after the last `.` of the file name; empty when the name has no extension or starts with its only dot. Never contains `,`. |
| `size` | integer | Size in bytes, digits only. |
| `last_change` | timestamp | `YYYY-MM-DDTHH:MM:SS` in `America/Costa_Rica` local time, matching `list_files`. |

Validation:

- Line 1 is exactly `path,extension,size,last_change`.
- Every later line has at least 4 comma-separated fields. The last three are `extension`, `size` and `last_change`, and the rest, rejoined with `,` and unquoted, is `path`.
- Rows are sorted by `path` in byte order (`LC_ALL=C`). There are no blank lines and no trailing comment.
- An empty Course has only the header line.

Lists exactly the files `list_files <course>` returns. It excludes, at the Course's top level only, `GLOSSARY.md`, `history.md`, `index.csv`, `index.md` (legacy) and `rejected.md`. Anywhere in the Course it excludes dotfiles, dot-folders and `~$*` lock files.

## Legacy Source Index (`index.md`)

Read-only, and only while a Course has no `index.csv`. The first write of the Course's Source Index removes it.

## State transitions per Course

```text
no index ──sync──▶ index.csv
index.md ──sync (Source Material changed) or rebuild --index-only──▶ index.csv (index.md removed)
index.md + index.csv ──read──▶ index.csv wins ──next write──▶ index.csv only
```

## Unchanged entities

- **Source Material**: the files listed. Nothing about them changes.
- **Source History** (`history.md`): same format. A conversion never appends to it.
