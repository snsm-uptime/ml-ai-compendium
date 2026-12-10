---
name: create-guide
description: Use knowledge from a compendium topic or theme to create a python notebook (ipynb) to explain and quiz the user.
disable-model-invocation: false
---

# Create Course Guide Skill

## Glossary (before)

1. If `GLOSSARY-MAP.md` exists at the repo root, read it and pick the bounded context this feature belongs to. If the context is unclear, ask the user before continuing. Then read that context's `GLOSSARY.md`. Without a map, read the root `GLOSSARY.md` if it exists. If neither exists, continue without creating one.
2. Use the glossary's canonical terms in questions and in spec edits; never use a term listed under `_Avoid_`. Treat a spec term that conflicts with the glossary as an ambiguity worth asking about.

## User Input

```text
$COURSE-NAME
```

You **MUST** consider the user input before proceeding (if not empty).

## Pre-Execution Checks
1. validate the course selected has content
    - to get the list of files for the topic run: `grep -rlE '^courses:.*$COURSE-NAME' compendium/
2. Based on dependencies between concepts, consider the most introductory path to the course.
    - to get the dependency list of all files from the past command, centralized into a unique list, run:
```sh
rg -l '^courses:.*\bmachine-learning\b' compendium/ -g '*.md' \
| xargs rg -N --no-filename -o '^dependencies:\s*\[(.*)\]' -r '$1' \
| tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -v '^$' | sort -u
```
3. Based on that list, draft a plan on how to teach the course content in a digestible way (the user is aware of concepts before the topic mentions them, so it's easy to follow)

## Instructions

/ask-compendium Create
  a python notebook guide through learning all topics
  from the course $COURSE-NAME. make it
  interactive and robust to validate my knowledge after
  you have explained the topics.