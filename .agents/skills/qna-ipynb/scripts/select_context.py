#!/usr/bin/env python3
"""Select the Concepts a question needs, from their frontmatter and text.

Reads every compendium/concepts/*.md (YAML frontmatter: aliases, tags, courses,
dependencies, links, created, updated) and scores each one against the question.
Concepts that match directly are seeds; their dependencies and links are added
one hop out. Explicit filters narrow the pool before scoring.

Usage:
  select_context.py "<question>" [--course C]... [--tag T]...
                    [--created-since YYYY-MM-DD] [--updated-since YYYY-MM-DD]
                    [--top N] [--max-concepts N] [--json]
  select_context.py --filter-only --course C [--updated-since D] ...   # no question

Stdlib only. Run from the repository root.
"""

import argparse
import json
import re
import sys
import unicodedata
from pathlib import Path

CONCEPTS = Path("compendium/concepts")
EXAMPLES = Path("compendium/examples")

# Words that carry no topic: articles, prepositions, question words, and the
# verbs that say what to do with the topic ("resuelve", "explain", ...).
STOPWORDS = set("""
a al con como cual cuales cuando de del desde donde el ella ellos en entre es esa ese
esta este esto eso la las le les lo los me mi no o para pero por porque que se si sin
sobre su sus te tu un una uno y ya hay son ser fue muy mas mas ademas
resuelve resolver explica explicar demuestra demostrar calcula calcular comprueba
comprobar verifica verificar compara comparar muestra mostrar practica practica
notebook pregunta ejercicio
a an and are as at be by can do does for from how i in is it its of on or that the
this to was what when where which why with show explain prove solve compute verify
compare
""".split())

# Matches that boost a Concept's score, weighted by where they match.
W_PHRASE = 6.0      # the question contains the Concept's title or an alias
W_TAG = 3.0         # the question contains one of the Concept's tags
W_TITLE_TOKEN = 1.5 # a content word from the title appears in the question
W_COURSE = 2.0      # the question names the Concept's course
W_SUMMARY_TOKEN = 0.5
SUMMARY_TOKEN_CAP = 3.0
SEED_MIN = 3.0      # a Concept this strong is a seed
DEP_FACTOR = 0.5    # score carried to a dependency of a seed
LINK_FACTOR = 0.3   # score carried to a link of a seed
MAX_LINKS_PER_SEED = 3


def fold(text):
    """Lowercase and strip accents, so 'Cálculo' matches 'calculo'."""
    text = unicodedata.normalize("NFKD", text.lower())
    return "".join(c for c in text if not unicodedata.combining(c))


def stem(word):
    """Drop a plural 's' so 'vectores propios' matches 'vector propio'."""
    return word[:-1] if len(word) > 3 and word.endswith("s") else word


def tokens(text):
    return [stem(t) for t in re.findall(r"[a-z0-9]+", fold(text))]


def content_tokens(text):
    return [t for t in tokens(text) if t not in STOPWORDS and len(t) > 1]


def phrase_in(phrase, question_tokens):
    """True when the phrase's tokens appear in the question as one run."""
    words = tokens(phrase)
    if not words:
        return False
    n = len(words)
    return any(question_tokens[i:i + n] == words for i in range(len(question_tokens) - n + 1))


def expand_alias(alias):
    """'principal component analysis (PCA)' -> it, plus 'principal component analysis' and 'PCA'."""
    names = [alias]
    match = re.match(r"^(.*?)\s*\((.+?)\)\s*$", alias)
    if match:
        names = [match.group(1), match.group(2)]
    return [n.strip() for n in names if n.strip()]


def parse_list(value):
    value = value.strip()
    if value.startswith("["):
        value = value[1:]
    if value.endswith("]"):
        value = value[:-1]
    items = [item.strip().strip("'\"") for item in value.split(",")]
    return [item for item in items if item]


def parse_concept(path):
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    meta = {}
    body_start = 0
    if lines and lines[0].strip() == "---":
        for i, line in enumerate(lines[1:], start=1):
            if line.strip() == "---":
                body_start = i + 1
                break
            if ":" in line:
                key, _, value = line.partition(":")
                meta[key.strip()] = value.strip()
    body = "\n".join(lines[body_start:])

    title = next((l[2:].strip() for l in lines[body_start:] if l.startswith("# ")), path.stem)
    summary = next(
        (l[2:].strip() for l in lines[body_start:]
         if l.startswith("> ") and not l.startswith("> [!")),
        "",
    )
    examples = sorted(set(re.findall(r"\[\[examples/([^\]|#]+)", body)))

    return {
        "slug": path.stem,
        "title": title,
        "aliases": [n for a in parse_list(meta.get("aliases", "")) for n in expand_alias(a)],
        "tags": parse_list(meta.get("tags", "")),
        "courses": parse_list(meta.get("courses", "")),
        "dependencies": parse_list(meta.get("dependencies", "")),
        "links": parse_list(meta.get("links", "")),
        "created": meta.get("created", "")[:10],
        "updated": meta.get("updated", "")[:10],
        "summary": summary,
        "examples": examples,
    }


def load_concepts(directory):
    if not directory.is_dir():
        sys.exit(f"select_context.py: no such directory: {directory}")
    return {c["slug"]: c for c in (parse_concept(p) for p in sorted(directory.glob("*.md")))}


def passes_filters(concept, args):
    if args.course and not set(concept["courses"]) & set(args.course):
        return False
    if args.tag and not set(concept["tags"]) & set(args.tag):
        return False
    if args.created_since and concept["created"] < args.created_since:
        return False
    if args.updated_since and concept["updated"] < args.updated_since:
        return False
    return True


def score(concept, question_tokens, question_courses):
    """Return (score, reasons) for one Concept against the question."""
    total = 0.0
    reasons = []

    names = [concept["title"], concept["slug"].replace("-", " ")] + concept["aliases"]
    for name in dict.fromkeys(names):
        if phrase_in(name, question_tokens):
            total += W_PHRASE
            reasons.append(f"nombre '{name}'")
            break

    for tag in concept["tags"]:
        if phrase_in(tag.replace("-", " "), question_tokens):
            total += W_TAG
            reasons.append(f"tag {tag}")

    title_words = set(content_tokens(concept["title"]))
    shared = title_words & set(question_tokens)
    if shared:
        total += W_TITLE_TOKEN * len(shared)
        reasons.append("título: " + ", ".join(sorted(shared)))

    for course in concept["courses"]:
        if course in question_courses:
            total += W_COURSE
            reasons.append(f"curso {course}")

    summary_words = set(content_tokens(concept["summary"])) & set(question_tokens)
    if summary_words:
        total += min(W_SUMMARY_TOKEN * len(summary_words), SUMMARY_TOKEN_CAP)
        reasons.append("resumen: " + ", ".join(sorted(summary_words)[:5]))

    return total, reasons


def question_courses(all_concepts, question_tokens):
    """Courses whose slug words all appear in the question ('calculo' and 'optimizacion')."""
    courses = set()
    for concept in all_concepts.values():
        for course in concept["courses"]:
            parts = course.split("-")
            if all(p in question_tokens for p in parts):
                courses.add(course)
    return courses


def select(all_concepts, args):
    pool = {s: c for s, c in all_concepts.items() if passes_filters(c, args)}
    question_tokens = tokens(args.question) if args.question else []
    courses_named = question_courses(all_concepts, question_tokens) if question_tokens else set()

    scored = {}
    for slug, concept in pool.items():
        if question_tokens:
            value, reasons = score(concept, question_tokens, courses_named)
        else:
            value, reasons = 1.0, ["filtro"]
        if value > 0:
            scored[slug] = (value, reasons)

    seeds = sorted(scored, key=lambda s: (-scored[s][0], s))
    seeds = [s for s in seeds if scored[s][0] >= SEED_MIN] or seeds[:1]
    if not question_tokens:
        seeds = sorted(pool, key=lambda s: (pool[s]["updated"], s), reverse=True)

    chosen = []
    for slug in seeds[: args.top]:
        chosen.append({
            "slug": slug,
            "role": "semilla",
            "score": round(scored.get(slug, (1.0, []))[0], 2),
            "reasons": scored.get(slug, (1.0, ["filtro"]))[1],
        })

    # Prerequisites come before siblings: every seed's dependencies are added
    # before any seed's links, so the cap cannot cut a prerequisite in favour of a sibling.
    # Within a role, neighbours are taken round-robin across seeds (first dependency of
    # every seed, then second, ...) so the strongest seed cannot use up the cap alone.
    seen = {c["slug"] for c in chosen}
    seeds = [c for c in chosen if c["role"] == "semilla"]
    for role, field, factor, limit in (
        ("dependencia", "dependencies", DEP_FACTOR, None),
        ("enlace", "links", LINK_FACTOR, MAX_LINKS_PER_SEED),
    ):
        lists = [(seed, all_concepts[seed["slug"]][field][:limit]) for seed in seeds]
        for rank in range(max((len(items) for _, items in lists), default=0)):
            for seed, items in lists:
                if rank >= len(items) or items[rank] not in all_concepts or items[rank] in seen:
                    continue
                chosen.append({"slug": items[rank], "role": role,
                               "score": round(seed["score"] * factor, 2),
                               "reasons": [f"{role} de {seed['slug']}"]})
                seen.add(items[rank])

    chosen = chosen[: args.max_concepts]
    for item in chosen:
        concept = all_concepts[item["slug"]]
        item.update({
            "title": concept["title"],
            "courses": concept["courses"],
            "tags": concept["tags"],
            "created": concept["created"],
            "updated": concept["updated"],
            "summary": concept["summary"],
            "file": f"compendium/concepts/{item['slug']}.md",
            "examples": [e for e in concept["examples"] if example_exists(e)],
        })
    return chosen


def example_exists(name):
    return any((EXAMPLES / f"{name}{ext}").exists() for ext in (".ipynb", ".md"))


def render(chosen, question):
    if not chosen:
        return "Sin coincidencias. Prueba otras palabras, quita filtros o usa --top."
    out = []
    if question:
        out.append(f"Pregunta: {question}")
    out.append(f"{len(chosen)} concepto(s) seleccionado(s):\n")
    for i, c in enumerate(chosen, 1):
        out.append(f"{i}. [{c['role']}] {c['title']}  ({c['slug']})  score={c['score']}")
        out.append(f"   archivo:  {c['file']}")
        out.append(f"   cursos:   {', '.join(c['courses'])}   tags: {', '.join(c['tags'])}")
        out.append(f"   fechas:   creado {c['created']}, actualizado {c['updated']}")
        out.append(f"   motivo:   {'; '.join(c['reasons'])}")
        if c["examples"]:
            out.append(f"   ejemplos: {', '.join(c['examples'])}")
        out.append("")
    return "\n".join(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("question", nargs="?", default="", help="the question, in any language")
    parser.add_argument("--course", action="append", default=[], help="keep only this course (repeatable, OR)")
    parser.add_argument("--tag", action="append", default=[], help="keep only Concepts with this tag (repeatable, OR)")
    parser.add_argument("--created-since", help="keep Concepts created on or after YYYY-MM-DD")
    parser.add_argument("--updated-since", help="keep Concepts updated on or after YYYY-MM-DD")
    parser.add_argument("--filter-only", action="store_true", help="skip text scoring; list the filtered pool by update date")
    parser.add_argument("--top", type=int, default=5, help="seeds to take from direct matches (default 5)")
    parser.add_argument("--max-concepts", type=int, default=10, help="total Concepts returned (default 10)")
    parser.add_argument("--json", action="store_true", help="print JSON instead of text")
    args = parser.parse_args()

    if args.filter_only:
        args.question = ""
    if not args.question and not (args.filter_only or args.course or args.tag
                                  or args.created_since or args.updated_since):
        parser.error("give a question, or a filter with --filter-only")

    all_concepts = load_concepts(CONCEPTS)
    chosen = select(all_concepts, args)

    if args.json:
        print(json.dumps({"question": args.question, "concepts": chosen}, ensure_ascii=False, indent=2))
    else:
        print(render(chosen, args.question))


if __name__ == "__main__":
    main()
