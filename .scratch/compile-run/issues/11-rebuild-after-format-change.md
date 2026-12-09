# Rebuild after format change

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 04, 08

## Question

When a convention changes (for example a new [Concept template](04-concept-template.md) or Example conventions) but no Source Material changed, the diff finds nothing and [Run packaging](08-run-packaging.md) runs nothing. Can Compile Sources rebuild existing Concepts and Examples (a flag, a separate command, or never), and if so, which sources does it re-read, and how are owner edits and the Historial kept?

## Answer

- **Entry point**: a `--rebuild` flag on Compile Sources: `/compile-sources --rebuild [<course folder>]`, owner-only. It covers every Concept and Example of that Course, or of all Courses. No new glossary term.
- **Reads only existing files**: Concepts, Examples and the Course Glossary are restructured to the current conventions; no Source Material is read. To re-read a source, the owner touches it so the normal diff picks it up.
- **Owner edits kept**: only structure changes (section order, heading names, format such as list to Notación table, front matter keys). No claim, citation or Historial bullet is reworded, added or removed. Content that fits no section stays under the closest one and the file is flagged in the report.
- **New sections needing sources** (for example a future `## Discrepancias`) are left out and listed in the report; they fill on the next change to that Concept's Source Material.
- **Trace**: each changed Concept gets a new `updated` and one dated `## Historial` bullet (`Formato actualizado (<convención>)`). Examples have no Historial; they appear in the report. Source History gets no heading.
- **Scope**: Concepts, Examples, Source Index (rerun `sources-sync.sh` without a history heading) and Course Glossary (structure only, written through domain-modeling after the confirm). Not Source History (append-only) or `rejected.md`.
- **Approval**: a chat summary (convention changed, counts per Course) and one single-select question, "Reconstruir N archivos" (Recomendado) / "Cancelar". `git diff` is the real review; the run never commits.
- **Pending changes**: a Course with unsynced Source Material changes is refused when named, or skipped and reported when no course is given; the owner runs `/compile-sources` first.
- **Examples**: each rebuilt Example runs again with `example-run.sh`; on failure the original is left untouched and the failure reported.
- **Packaging**: main session does the pending-changes check, summary and confirm; one writer subagent per Course (fresh context) restructures, runs Examples and reports. No reader or merger subagents. Temporary files in `.cache/compile-sources/<run-time>/`.
