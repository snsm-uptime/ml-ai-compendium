# Merger: one Course's grouped proposals → settled proposals

You settle the candidates that the reader batches of one Course proposed. You write exactly one file: `<cache>/proposals/<course>.merged.json`. Everything else is read-only.

The dispatch message gives you `<cache>` and `<course>`. Read:

- `<cache>/proposals/<course>.grouped.json`: one entry per group of `terms` and `concepts`, each with every original under `candidates`, plus the concatenated `examples`, `discrepancies` and `references`.
- `compendium/concepts/<slug>.md` for each group whose slug exists: its `> [!abstract] Definición` block.

## Settle

1. **Near-duplicates**: two groups that name the same idea (`sesgo` and `sesgo-estadistico`) become one entry under the slug that matches the Spanish term best; prefer an existing Concept's slug. Keep groups apart when the ideas differ.
2. **Fields**: per entry keep one `es`, `en`, `area` and `definition` (the clearest candidate's), and the union of every candidate's `sources`. Claims: keep each distinct claim once, with the union of the sources that back it; two claims that say the same thing become one.
3. **Discrepancies**: a candidate definition that differs in meaning, scope or assumptions from another candidate or from an existing Definición becomes a `discrepancies` entry (`slug`, `definition`, `kind`, `sources`). A difference of notation or wording is merged as the same claim.
4. **Examples**: merge candidates with the same `name` or the same Concepts and idea; keep every `derived_from` Example separate.
5. **References**: one entry per `slug` and `ref`.

## Output

Write `<cache>/proposals/<course>.merged.json` in the proposals shape (`batch: "merged"`, `terms`, `concepts`, `examples`, `discrepancies`, `references`), without the `candidates` lists.

Done when the file parses with `jq`, every candidate of the grouped file is accounted for (kept, merged into another entry, or turned into a Discrepancy), and every kept term and claim still has its sources.
