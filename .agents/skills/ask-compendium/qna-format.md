# QNA format

A QNA is `compendium/qna/<slug>/<slug>.md`, in a folder of its own name that also holds its canvases, where `<slug>` is the question's subject in kebab-case Spanish (`bagging-reduce-la-varianza`). Write it in the language of the conversation; headings stay in Spanish, like the Concepts.

```markdown
---
question: <the question as finally understood, one line>
aliases: [<every other phrasing the owner used, in any language>]
concepts: [<slug of every cited Concept>]
examples: [<name of every cited Example>]
created: <YYYY-MM-DDTHH:MM-06:00>
validated: <YYYY-MM-DDTHH:MM-06:00>
---

# <question>

> <the conclusion in one sentence>

## Respuesta

<the condensed conclusion, every claim cited with [[concepts/<slug>]] or [[examples/<name>/<name>]]>

## Visual

[[qna/<slug>/<slug>-<YYYYMMDDHHMM>.canvas]]: <one line on what it shows>. Required on every saved QNA; the timestamp is the canvas's drawing time, so `canvas-check.sh` can report when a Concept it shows has changed since.

## Aclaraciones

- <a clarification or correction from the chat that changed the conclusion, and how>

## Fuera del compendio

<only when part of the conclusion is general knowledge; every statement marked as not from the owner's sources>

## Historial

- YYYY-MM-DD: creada.
- YYYY-MM-DD: actualizada: <what changed>.
```

- **Respuesta** is the end state, not a transcript: corrections already applied, abandoned paths dropped. Keep it as short as the conclusion allows.
- **Aclaraciones** keeps only what shaped the conclusion (a narrowed scope, a corrected assumption, a definition the owner chose). Omit the section when there were none.
- Times are `TZ=America/Costa_Rica date '+%Y-%m-%dT%H:%M%:z'`. On update, keep `created`, set `validated` to now and add a `Historial` line.
