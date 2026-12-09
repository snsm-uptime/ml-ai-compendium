# Quickstart: validate Source Index as CSV

Run from the repository root on branch `002-source-index-csv`.

## 1. Tests

```bash
tests/run.sh
```

Expected: every test passes, including the new CSV cases in `test_common.sh` (round-trip, quoted path, bad header, legacy fallback), `test_sources_sync.sh` (CSV output, `index.md` removed) and `test_sources_changed.sh` (an unconverted Course is not reported).

## 2. No false changes before conversion (SC-004)

```bash
scripts/sources-changed.sh        # with the three index.md files still in place
```

Expected: no output.

## 3. Convert the vault (US3, SC-003)

```bash
before=$(mktemp -d)
for c in $(ls compendium/sources); do
  bash -c 'source scripts/compile-common.sh; read_index "$0"' "$c" > "$before/$c"
done
```

Then run `/compile-sources --rebuild`, which flags each `index.md` and rewrites it through `sources-sync.sh <course> <run-time> --index-only`. Afterwards:

```bash
ls compendium/sources/*/index.md 2>/dev/null          # prints nothing
head -1 compendium/sources/*/index.csv                # path,extension,size,last_change
for c in $(ls compendium/sources); do
  diff <(bash -c 'source scripts/compile-common.sh; read_index "$0"' "$c") "$before/$c" && echo "$c same rows"
done
git diff --stat -- 'compendium/sources/*/history.md'  # empty: Source History untouched
scripts/sources-changed.sh                            # still no output (SC-004)
```

Running `/compile-sources --rebuild` again reports nothing nonconforming for the Source Index.

## 4. Queries (US1, SC-001)

```bash
awk -F, 'NR>1 && $(NF-2)=="ipynb"' compendium/sources/machine-learning/index.csv
grep -F 'resumen-completo.md,' compendium/sources/machine-learning/index.csv
```

Expected: only the matching rows.

## 5. Size (SC-002)

```bash
git show HEAD:compendium/sources/machine-learning/index.md | wc -c   # and the other two
wc -c compendium/sources/*/index.csv
```

Expected: the CSV total is at least 20% below the Markdown total (2,067 bytes before).
