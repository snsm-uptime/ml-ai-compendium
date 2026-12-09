# Source History and Source Index format

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 01

## Question

What exactly does one Source History entry look like (date-time and timezone, change type, old and new path for renames), and what columns does the Source Index table have? How are Graded Material files shown in both without revealing their content?

## Answer

- **Source History** (`sources/<course>/history.md`): append-only, oldest first; the first run writes `# Source History: <course>`. Each run that changes something adds one heading `## YYYY-MM-DDTHH:MM-06:00` (run time, `America/Costa_Rica`); a run with no changes writes nothing. One bullet per change: `` - added `p` ``, `` - updated `p` `` (size or change time differs), `` - renamed `old` → `new` ``, `` - removed `p` ``.
- Paths are relative to `sources/<course>/`; moving a file into or out of `graded/` is a rename. A rename is recorded only when exactly one vanished file matches exactly one new file by size and change time; any other case is removed plus added.
- **Source Index** (`sources/<course>/index.md`): table `Path` (backticked, relative) | `Extension` | `Size` (bytes) | `Last change` (`YYYY-MM-DDTHH:MM:SS`, local, as `ls --time-style=+%Y-%m-%dT%H:%M:%S` prints it), sorted by path; untouched by a run with no changes. Plain paths, not Obsidian links, so `sources-changed.sh` parses it trivially.
- **Graded Material** is listed in both like any other file (path, extension, size, change time); nothing ever describes its content.
- Excluded from both: the Course's own `GLOSSARY.md`, `history.md`, `index.md`, dotfiles and `~$*` lock files.
