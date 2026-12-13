"""Motor de preguntas y verificadores de ejercicios de la guía de estudio de Probabilidad y Estadística.

API pública que usa el cuaderno:

    quiz(topic)            muestra las preguntas de un tema
    exam(n=24, seed=None)  examen mixto, calificado al final, que da más peso a tus puntos débiles
    progress()             marcador por tema y conceptos que repasar
    answer(qid, response)  respuesta en modo texto cuando ipywidgets no está disponible
    reset_progress(True)   borra el progreso guardado

    check_*(...)           ejercicios de programación calificados automáticamente (ver cada docstring)
    run_*(...)             funciones auxiliares que ejecutan tu código de ejercicio en una tarea mayor
    load_heights()         heights_data.csv del curso, leído desde tu bóveda
    show_solution(cid)     solución de referencia (cuenta como fallo si aún no has superado el ejercicio)

El progreso se guarda en ``progreso.json``, junto a este archivo, así que sobrevive a los reinicios del kernel.
Aviso: las soluciones de referencia están en este archivo.
"""

from __future__ import annotations

import html
import json
import math
import random
import re
import time
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path

import numpy as np
from IPython.display import HTML, display

try:
    import ipywidgets as W

    HAS_WIDGETS = True
except ImportError:  # text-mode fallback
    W = None
    HAS_WIDGETS = False

from pe_bank import BANK, TOPICS

_BY_ID = {q["id"]: q for q in BANK}
assert len(_BY_ID) == len(BANK), "duplicate question ids"

CODE = {
    "code-atleastone": ("reglas", "P(al menos uno) con la regla del producto", ["regla-del-producto", "regla-de-la-suma"]),
    "code-bayes": ("bayes", "A posteriori de una prueba diagnóstica", ["teorema-de-bayes"]),
    "code-moments": ("momentos", "Expected value and variance", ["valor-esperado", "varianza"]),
    "code-pearson": ("dos_variables", "Pearson correlation from scratch", ["covarianza", "correlacion"]),
    "code-zscore": ("dos_variables", "Z-Score standardization", ["z-score"]),
    "code-pmf": ("discretas", "Binomial and Poisson PMFs", ["distribucion-binomial", "distribucion-de-poisson"]),
    "code-expsample": ("continuas", "Exponential sampler (inverse transform)", ["distribucion-exponencial"]),
    "code-clt": ("tcl", "Standardized sample means", ["teorema-central-del-limite"]),
    "code-ab": ("hipotesis", "Estadístico de la prueba A/B y valor p", ["prueba-a-b", "valor-p"]),
    "code-qq": ("ajuste", "Q-Q plot points", ["grafico-q-q"]),
    "code-ks": ("ajuste", "Kolmogorov-Smirnov statistic", ["prueba-de-bondad-de-ajuste"]),
    "code-metrics": ("metricas", "Confusion counts and metrics", ["matriz-de-confusion", "precision", "sensibilidad", "especificidad", "valor-predictivo-negativo", "exactitud", "f1-score"]),
    "code-fbeta": ("metricas", "Fβ-Score", ["f-beta-score"]),
    "code-f1multi": ("metricas", "Macro, micro and weighted F1", ["f1-score"]),
    "code-entropy": ("entropia", "Shannon entropy", ["entropia"]),
    "code-xent": ("entropia", "Cross-entropy and log-loss", ["entropia-cruzada"]),
    "code-r2": ("r2", "Coefficient of determination", ["coeficiente-de-determinacion"]),
}

PROGRESS_FILE = Path(__file__).with_name("progreso.json")


# --------------------------------------------------------------- persistence
def _load() -> dict:
    try:
        return json.loads(PROGRESS_FILE.read_text())
    except (FileNotFoundError, json.JSONDecodeError):
        return {}


_P = _load()


def _save() -> None:
    PROGRESS_FILE.write_text(json.dumps(_P, indent=1, ensure_ascii=False))


def _record(qid: str, ok: bool) -> None:
    rec = _P.setdefault(qid, {"attempts": 0, "first": None, "last": None})
    rec["attempts"] += 1
    if rec["first"] is None:
        rec["first"] = bool(ok)
    rec["last"] = bool(ok)
    rec["ts"] = time.strftime("%Y-%m-%d %H:%M")
    _save()


def reset_progress(confirm: bool = False) -> None:
    """Erase all saved progress. Call ``reset_progress(True)`` to confirm."""
    if not confirm:
        print("No se ha borrado nada. Llama a reset_progress(True) para borrar tu progreso.")
        return
    _P.clear()
    _save()
    print("Progress erased.")


# ------------------------------------------------------------------- grading
def _to_number(text) -> float:
    if isinstance(text, (int, float)):
        return float(text)
    s = str(text).strip().replace(",", ".")
    return float(Fraction(s)) if "/" in s else float(s)


def _grade(q: dict, resp) -> bool:
    t = q["type"]
    if t == "mcq":
        return resp == q["answer"]
    if t == "multi":
        return set(resp) == set(q["answer"])
    if t == "match":
        return list(resp) == list(q["answer"])
    if t == "num":
        tol = q.get("tol", 1e-6)
        return abs(_to_number(resp) - q["answer"]) <= tol + 1e-12
    raise ValueError(t)


def _incomplete(q: dict, resp) -> bool:
    t = q["type"]
    if t == "mcq":
        return resp is None
    if t == "multi":
        return len(resp) == 0
    if t == "match":
        return any(r is None for r in resp)
    if t == "num":
        try:
            _to_number(resp)
            return False
        except (ValueError, ZeroDivisionError):
            return True
    return False


def _answer_text(q: dict) -> str:
    t = q["type"]
    if t == "mcq":
        return q["options"][q["answer"]]
    if t == "multi":
        return "; ".join(q["options"][i] for i in sorted(q["answer"]))
    if t == "match":
        return "<br>".join(f"{it} → <b>{q['choices'][a]}</b>" for it, a in zip(q["items"], q["answer"]))
    if t == "num":
        a = q["answer"]
        return f"{a:g}" if float(a).is_integer() else f"{a:.4g}"
    return ""


def _refs_html(refs) -> str:
    return " · ".join(f"<code>[[concepts/{r}]]</code>" for r in refs)


def _ext_html(q) -> str:
    return "<br><small>⚠️ Esta respuesta se apoya en una fuente externa marcada en el concepto, no en el material de tu curso.</small>" if q.get("ext") else ""


def _explain_html(q, ok: bool, reveal: bool) -> str:
    if ok:
        head = "<span style='color:#1a7f37'><b>✅ Correct.</b></span> "
    elif reveal:
        head = f"<span style='color:#cf222e'><b>❌ Not quite.</b></span> Answer: {_answer_text(q)}<br>"
    else:
        head = "<span style='color:#9a6700'><b>✗ Todavía no.</b></span> Piénsalo de nuevo e inténtalo una vez más; la respuesta se muestra tras un segundo fallo."
        return head
    return f"{head}{q['why']}{_ext_html(q)}<br><small>Review: {_refs_html(q['refs'])}</small>"


# ------------------------------------------------------------ widget render
_BOX = W.Layout(border="1px solid #d0d7de", padding="8px 12px", margin="8px 0", width="98%") if HAS_WIDGETS else None


def _option_rows(labels):
    """Una casilla sin etiqueta por opción, con el texto en un widget HTML que se ajusta al ancho."""
    boxes = [W.Checkbox(value=False, indent=False, layout=W.Layout(width="28px")) for _ in labels]
    rows = [W.HBox([b, W.HTML(lab, layout=W.Layout(width="92%"))], layout=W.Layout(align_items="center"))
            for b, lab in zip(boxes, labels)]
    return rows, boxes


def _input_widget(q: dict):
    """Devuelve (widget, getter) para una pregunta, con las opciones barajadas."""
    t = q["type"]
    if t == "mcq":
        order = random.sample(range(len(q["options"])), len(q["options"]))
        rows, boxes = _option_rows([q["options"][i] for i in order])
        # radio behaviour with checkboxes: long labels wrap, unlike RadioButtons
        def _only_one(change):
            if change["new"]:
                for b in boxes:
                    if b is not change["owner"]:
                        b.value = False
        for b in boxes:
            b.observe(_only_one, names="value")
        get = lambda: next((order[j] for j, b in enumerate(boxes) if b.value), None)
        return W.VBox(rows), get
    if t == "multi":
        order = random.sample(range(len(q["options"])), len(q["options"]))
        rows, boxes = _option_rows([q["options"][i] for i in order])
        get = lambda: [order[j] for j, b in enumerate(boxes) if b.value]
        return W.VBox([W.HTML("<i>Select all that apply.</i>")] + rows), get
    if t == "match":
        opts = [("— choose —", None)] + [(c, i) for i, c in enumerate(q["choices"])]
        dds = [W.Dropdown(options=opts, value=None, layout=W.Layout(width="40%")) for _ in q["items"]]
        rows = [W.HBox([W.HTML(f"{it}", layout=W.Layout(width="55%")), dd]) for it, dd in zip(q["items"], dds)]
        return W.VBox(rows), (lambda: [d.value for d in dds])
    if t == "num":
        txt = W.Text(placeholder="un número, p. ej. 0.25 o 1/4", layout=W.Layout(width="260px"))
        return txt, (lambda: txt.value)
    raise ValueError(t)


def _title(q: dict, n: int) -> str:
    kind = {"mcq": "one answer", "multi": "several answers", "match": "match", "num": "number", "open": "explain"}[q["type"]]
    flag = " ⚠️" if q.get("ext") else ""
    return f"<b>Q{n}</b> <small style='color:#57606a'>[{q['id']} · {kind}{flag}]</small><br>{q['q']}"


def _question_widget(q: dict, n: int):
    if q["type"] == "open":
        return _open_widget(q, n)
    inp, get = _input_widget(q)
    btn = W.Button(description="Check", button_style="primary", layout=W.Layout(width="110px"))
    out = W.HTML()
    state = {"misses": 0, "solved": False}

    def on_click(_):
        resp = get()
        if _incomplete(q, resp):
            out.value = "<i>Give a complete answer first.</i>"
            return
        try:
            ok = _grade(q, resp)
        except Exception as e:  # malformed number etc.
            out.value = f"<i>No se pudo leer tu respuesta: {html.escape(str(e))}</i>"
            return
        if not state["solved"]:
            _record(q["id"], ok)
        if ok:
            state["solved"] = True
            out.value = _explain_html(q, True, True)
        else:
            state["misses"] += 1
            out.value = _explain_html(q, False, state["misses"] >= 2)
            if state["misses"] >= 2:
                state["solved"] = True  # revealed: further attempts are not recorded

    btn.on_click(on_click)
    return W.VBox([W.HTML(_title(q, n)), inp, btn, out], layout=_BOX)


def _open_widget(q: dict, n: int):
    area = W.Textarea(placeholder="Escribe aquí tu explicación antes de revelar la respuesta modelo…",
                      layout=W.Layout(width="95%", height="90px"))
    show = W.Button(description="Show model answer", layout=W.Layout(width="190px"))
    out = W.HTML()
    rate = W.ToggleButtons(options=["Nailed it", "Partially", "Missed it"], value=None)
    rate.layout.display = "none"
    msg = W.HTML()

    def on_show(_):
        if len(area.value.strip()) < 25:
            out.value = "<i>Escribe al menos una frase primero: recuperar la información es el objetivo del ejercicio.</i>"
            return
        out.value = f"<b>Model answer:</b> {q['model']}<br><small>Review: {_refs_html(q['refs'])}</small><br>How did yours compare?"
        rate.layout.display = None

    def on_rate(change):
        if change["new"] is None:
            return
        _record(q["id"], change["new"] == "Nailed it")
        msg.value = "<small>Guardado. 'Parcialmente' y 'Fallado' cuentan como temas para repasar.</small>"

    show.on_click(on_show)
    rate.observe(on_rate, names="value")
    return W.VBox([W.HTML(_title(q, n)), area, show, out, rate, msg], layout=_BOX)


# --------------------------------------------------------------- text mode
def _print_text(q: dict, n: int) -> None:
    print(f"\nQ{n} [{q['id']}] {re.sub('<[^>]+>', '', q['q'])}")
    t = q["type"]
    if t in ("mcq", "multi"):
        for i, o in enumerate(q["options"]):
            print(f"   {chr(97 + i)}) {re.sub('<[^>]+>', '', o)}")
        hint = '"b"' if t == "mcq" else '["a", "c"]'
    elif t == "match":
        print("   choices: " + "  ".join(f"{chr(97 + i)}) {c}" for i, c in enumerate(q["choices"])))
        for it in q["items"]:
            print(f"   - {it}")
        hint = "one letter per item, e.g. " + str(["a"] * len(q["items"]))
    elif t == "num":
        hint = "a number"
    else:
        print("   (open question: write your answer, then run answer(qid, 'show'))")
        return
    print(f'   → answer("{q["id"]}", {hint})')


def answer(qid: str, response):
    """Respuesta en modo texto. Letras para las opciones y las elecciones, un número para las preguntas numéricas."""
    q = _BY_ID[qid]
    if q["type"] == "open":
        print("Model answer:", q["model"])
        print("Luego valora tu respuesta: rate(qid, True) si lo tenías claro, rate(qid, False) en caso contrario.")
        return
    conv = lambda s: ord(str(s).strip().lower()) - 97
    if q["type"] == "mcq":
        resp = conv(response)
    elif q["type"] in ("multi", "match"):
        resp = [conv(r) for r in response]
    else:
        resp = response
    prior = _P.get(qid, {}).get("attempts", 0)
    ok = _grade(q, resp)
    _record(qid, ok)
    text = _explain_html(q, ok, reveal=ok or prior >= 1)
    print(re.sub("<[^>]+>", " ", text.replace("<br>", "\n")))


def rate(qid: str, nailed_it: bool) -> None:
    """Text-mode self-rating for open questions."""
    _record(qid, nailed_it)
    print("Saved.")


# -------------------------------------------------------------------- quiz
def quiz(topic: str) -> None:
    """Muestra cada pregunta de un tema. El orden de las opciones se baraja cada vez."""
    if topic not in TOPICS:
        raise KeyError(f"unknown topic {topic!r}; choose from {list(TOPICS)}")
    qs = [q for q in BANK if q["topic"] == topic]
    display(HTML(f"<h3>Check yourself · {TOPICS[topic]}</h3>"
                 "<small>Tu primer intento es el que cuenta para el dominio. Un fallo te da otra oportunidad antes de mostrar la respuesta.</small>"))
    for n, q in enumerate(qs, 1):
        if HAS_WIDGETS:
            display(_question_widget(q, n))
        else:
            _print_text(q, n)


# -------------------------------------------------------------------- exam
def _weight(qid: str) -> float:
    rec = _P.get(qid)
    if rec is None:
        return 2.0  # never seen
    if rec["last"] is False:
        return 4.0  # currently wrong
    if rec["first"] is False:
        return 2.5  # recovered after a miss
    return 1.0  # mastered


def exam(n: int = 24, seed: int | None = None, topics=None) -> None:
    """Un examen mixto que se califica al final. Es más probable que salgan las preguntas que fallaste o que nunca viste."""
    rng = random.Random(seed)
    pool = [q for q in BANK if q["type"] != "open" and (topics is None or q["topic"] in topics)]
    n = min(n, len(pool))
    chosen, by_topic = [], defaultdict(list)
    for q in pool:
        by_topic[q["topic"]].append(q)
    # one per topic first (weighted), then fill weighted without replacement
    for t, qs in by_topic.items():
        if len(chosen) < n:
            chosen.append(rng.choices(qs, weights=[_weight(q["id"]) for q in qs])[0])
    rest = [q for q in pool if q not in chosen]
    while len(chosen) < n and rest:
        pick = rng.choices(rest, weights=[_weight(q["id"]) for q in rest])[0]
        chosen.append(pick)
        rest.remove(pick)
    rng.shuffle(chosen)

    if not HAS_WIDGETS:
        print(f"Exam: {len(chosen)} questions. Answer each with answer(qid, ...).")
        for i, q in enumerate(chosen, 1):
            _print_text(q, i)
        return

    items = []
    for i, q in enumerate(chosen, 1):
        inp, get = _input_widget(q)
        out = W.HTML()
        items.append((q, get, out, W.VBox([W.HTML(_title(q, i)), inp, out], layout=_BOX)))
    grade_btn = W.Button(description="Grade exam", button_style="success", layout=W.Layout(width="160px"))
    summary = W.HTML()

    def on_grade(_):
        missing = [i for i, (q, get, _, _) in enumerate(items, 1) if _incomplete(q, get())]
        if missing:
            summary.value = f"<b>Answer every question first.</b> Missing: {', '.join(f'Q{m}' for m in missing)}"
            return
        score, per = 0, defaultdict(lambda: [0, 0])
        for q, get, out, _ in items:
            try:
                ok = _grade(q, get())
            except Exception:
                ok = False
            _record(q["id"], ok)
            score += ok
            per[q["topic"]][0] += ok
            per[q["topic"]][1] += 1
            out.value = _explain_html(q, ok, reveal=True)
        grade_btn.disabled = True
        pct = 100 * score / len(items)
        rows = "".join(f"<tr><td>{TOPICS[t]}</td><td>{a}/{b}</td></tr>" for t, (a, b) in sorted(per.items(), key=lambda kv: list(TOPICS).index(kv[0])))
        verdict = "🎉 Excellent" if pct >= 90 else "👍 Solid" if pct >= 75 else "📚 Keep reviewing" if pct >= 50 else "🔁 Volver a las secciones"
        summary.value = (f"<h3>Score: {score}/{len(items)} ({pct:.0f} %) · {verdict}</h3>"
                         f"<table>{rows}</table><small>Desplázate hacia arriba para ver las explicaciones. Ejecuta <code>progress()</code> para ver el panorama completo.</small>")

    grade_btn.on_click(on_grade)
    display(HTML(f"<h3>Exam · {len(items)} preguntas</h3><small>Sin retroalimentación hasta que calificas. Las preguntas flojas o no vistas aparecen con más frecuencia.</small>"))
    for *_, box in items:
        display(box)
    display(W.VBox([grade_btn, summary]))


# ---------------------------------------------------------------- progress
def progress() -> None:
    """Marcador por tema, más los conceptos detrás de tus fallos."""
    rows, review = [], Counter()
    for t, title in TOPICS.items():
        ids = [q["id"] for q in BANK if q["topic"] == t] + [c for c, (ct, *_ ) in CODE.items() if ct == t]
        seen = [i for i in ids if i in _P]
        first_ok = sum(_P[i]["first"] for i in seen)
        now_ok = sum(_P[i]["last"] for i in seen)
        for i in seen:
            if not _P[i]["last"] or not _P[i]["first"]:
                refs = _BY_ID[i]["refs"] if i in _BY_ID else CODE[i][2]
                review.update(refs)
        if not seen:
            status = "⬜ not started"
        elif len(seen) == len(ids) and first_ok / len(ids) >= 0.8 and now_ok == len(ids):
            status = "🟩 mastered"
        elif now_ok / len(seen) >= 0.7:
            status = "🟨 in progress"
        else:
            status = "🟥 review"
        rows.append(f"<tr><td>{title}</td><td>{len(seen)}/{len(ids)}</td>"
                    f"<td>{(100 * first_ok / len(seen)) if seen else 0:.0f} %</td>"
                    f"<td>{(100 * now_ok / len(seen)) if seen else 0:.0f} %</td><td>{status}</td></tr>")
    table = ("<table><tr><th>Topic</th><th>Attempted</th><th>First try</th><th>Now correct</th><th>Status</th></tr>"
             + "".join(rows) + "</table>")
    rev = ("<p><b>Conceptos para repasar</b> (ábrelos en Obsidian):<br>"
           + "<br>".join(f"<code>[[concepts/{r}]]</code> ×{c}" for r, c in review.most_common()) + "</p>") if review else ""
    todo = [f"{CODE[c][1]} (<code>{c}</code>)" for c in CODE if not _P.get(c, {}).get("last")]
    code = ("<p><b>Coding exercises not passed yet:</b> " + ", ".join(todo) + "</p>") if todo else "<p>All coding exercises passed. ✅</p>"
    display(HTML(table + rev + code))


# ======================================================= exercise checkers
def _report(cid: str, results) -> bool:
    """results: list of (name, ok, detail)."""
    ok_all = all(ok for _, ok, _ in results)
    _record(cid, ok_all)
    lines = "".join(
        f"<li>{'✅' if ok else '❌'} {html.escape(name)}{'' if ok else ' — ' + html.escape(str(detail))}</li>"
        for name, ok, detail in results)
    head = (f"<b style='color:#1a7f37'>All {len(results)} tests passed.</b>" if ok_all
            else f"<b style='color:#cf222e'>{sum(not ok for _, ok, _ in results)} of {len(results)} tests failed.</b>")
    display(HTML(f"<div style='border-left:4px solid {'#1a7f37' if ok_all else '#cf222e'};padding-left:10px'>"
                 f"<b>{CODE[cid][1]}</b>: {head}<ul>{lines}</ul></div>"))
    return ok_all


def _safe(fn, *args):
    try:
        return fn(*args), None
    except NotImplementedError:
        return None, "not implemented yet"
    except Exception as e:  # report, don't crash the notebook
        return None, f"{type(e).__name__}: {e}"




def _close(a, b, tol=1e-6) -> bool:
    try:
        return bool(np.allclose(np.asarray(a, float), np.asarray(b, float), atol=tol, rtol=1e-6))
    except Exception:
        return False


def _fmt(x):
    try:
        return np.round(np.asarray(x, float), 5).tolist()
    except Exception:
        return repr(x)


def _cases(res, name, fn, cases, ref, tol=1e-6):
    """Ejecuta fn con cada tupla de argumentos; compara con ref(*args)."""
    bad, err = 0, None
    for args in cases:
        got, err = _safe(fn, *args)
        if err:
            break
        bad += not _close(got, ref(*args), tol)
    res.append((name, err is None and bad == 0, err or f"{bad} of {len(cases)} cases differ"))


# ---- vault data
def load_heights():
    """La muestra de alturas del curso (cm), leída desde compendium/sources/probabilidad-estadistica."""
    rel = Path("compendium/sources/probabilidad-estadistica/assets/solved-notebook/heights_data.csv")
    for base in [Path(__file__).resolve().parent, *Path(__file__).resolve().parents]:
        if (base / rel).exists():
            lines = (base / rel).read_text().splitlines()
            return np.array([float(v) for v in lines[1:] if v.strip()])
    raise FileNotFoundError(f"could not find {rel} above {Path(__file__).parent}")


# ---- 1 · rules
def _ref_atleast(probs):
    return 1 - float(np.prod([1 - p for p in probs]))


def check_at_least_one(p_at_least_one) -> bool:
    """p_at_least_one(probs) -> P(ocurre al menos uno de varios sucesos INDEPENDIENTES)."""
    res = []
    for probs, exp_, name in [([0.5, 0.5], 0.75, "two coins: at least one head"),
                              ([1 / 6] * 4, 1 - (5 / 6) ** 4, "four dice: at least one six"),
                              ([], 0.0, "no events → 0"),
                              ([1.0, 0.3], 1.0, "a certain event → 1")]:
        got, err = _safe(p_at_least_one, list(probs))
        res.append((f"{name} = {exp_:.4f}", err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(1)
    _cases(res, "30 random lists of probabilities", p_at_least_one,
           [(list(rng.uniform(0, 1, int(rng.integers(1, 8)))),) for _ in range(30)], _ref_atleast)
    return _report("code-atleastone", res)


# ---- 2 · Bayes
def _ref_post(prior, sens, spec):
    return sens * prior / (sens * prior + (1 - spec) * (1 - prior))


def check_bayes(posterior) -> bool:
    """posterior(prior, sensitivity, specificity) -> P(disease | positive test)."""
    res = []
    for args, name in [((0.01, 0.99, 0.95), "rare disease, good test ≈ 0.1667"),
                       ((0.5, 0.9, 0.9), "prior 0.5, symmetric test = 0.9"),
                       ((0.2, 1.0, 1.0), "perfect test → 1")]:
        got, err = _safe(posterior, *args)
        res.append((name, err is None and _close(got, _ref_post(*args)), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(2)
    _cases(res, "40 random (prior, sensitivity, specificity)", posterior,
           [tuple(rng.uniform([0.001, 0.5, 0.5], [0.99, 0.999, 0.999])) for _ in range(40)], _ref_post)
    return _report("code-bayes", res)


# ---- 3 · moments
def _ref_E(v, p):
    return float(np.dot(v, p))


def _ref_V(v, p):
    v, p = np.asarray(v, float), np.asarray(p, float)
    return float(np.dot(p, (v - np.dot(v, p)) ** 2))


def check_moments(expectation, variance) -> bool:
    """expectation(values, probs) -> E[X]; variance(values, probs) -> Var(X) = E[(X − E[X])²]."""
    res = []
    die = (np.arange(1, 7), np.full(6, 1 / 6))
    for fn, exp_, name in [(expectation, 3.5, "die: E = 3.5"), (variance, 35 / 12, "die: Var = 35/12")]:
        got, err = _safe(fn, *die)
        res.append((name, err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    got, err = _safe(variance, np.array([0, 1, 2]), np.array([0.2, 0.5, 0.3]))
    res.append(("values 0,1,2 with p 0.2,0.5,0.3: Var = 0.49", err is None and _close(got, 0.49), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(3)
    cases = []
    for _ in range(30):
        k = int(rng.integers(2, 9))
        p = rng.dirichlet(np.ones(k))
        cases.append((rng.normal(0, 10, k), p))
    _cases(res, "30 random distributions: E[X]", expectation, cases, _ref_E)
    _cases(res, "30 random distributions: Var(X)", variance, cases, _ref_V)
    return _report("code-moments", res)


# ---- 4 · two variables
def check_pearson(pearson_r) -> bool:
    """pearson_r(x, y) -> r de Pearson, según la fórmula del curso (¡sin np.corrcoef!)."""
    res = []
    x = np.array([1, 2, 3, 4, 5.0])
    for y, exp_, name in [(2 * x + 1, 1.0, "y = 2x + 1 → r = 1"), (-x, -1.0, "y = −x → r = −1"),
                          (np.array([2, 1, 4, 3, 5.0]), 0.8, "small hand example → r = 0.8")]:
        got, err = _safe(pearson_r, x, y)
        res.append((name, err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(4)
    cases = []
    for _ in range(30):
        xx = rng.normal(size=50)
        cases.append((xx, rng.normal() * xx + rng.normal(size=50)))
    _cases(res, "30 random samples vs np.corrcoef", pearson_r, cases, lambda a, b: np.corrcoef(a, b)[0, 1])
    xx, yy = cases[0]
    g1, e1 = _safe(pearson_r, xx, yy)
    g2, e2 = _safe(pearson_r, 100 * xx + 7, yy)
    res.append(("unit-free: r(100x + 7, y) = r(x, y)", e1 is None and e2 is None and _close(g1, g2), e1 or e2 or f"{_fmt(g1)} vs {_fmt(g2)}"))
    return _report("code-pearson", res)


def check_zscore(zscore) -> bool:
    """zscore(x) -> (x − media)/desv. típica, con la desviación típica poblacional (ddof=0), como hace StandardScaler."""
    res = []
    got, err = _safe(zscore, np.array([2, 4, 4, 4, 5, 5, 7, 9.0]))
    res.append(("[2,4,4,4,5,5,7,9]: mean 5, σ 2", err is None and _close(got, [-1.5, -0.5, -0.5, -0.5, 0, 0, 1, 2]), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(5)
    x = rng.normal(170, 9, 200)
    x0 = x.copy()
    got, err = _safe(zscore, x)
    if err is None:
        g = np.asarray(got, float)
        res.append(("el resultado tiene media 0 y desviación típica 1", _close(g.mean(), 0, 1e-9) and _close(g.std(), 1, 1e-9), f"mean {g.mean():.4f}, std {g.std():.4f} (did you use ddof=0?)"))
        res.append(("returns a new array, input untouched", np.array_equal(x, x0), "tu función modificó x en su lugar"))
    else:
        res.append(("200 heights", False, err))
    return _report("code-zscore", res)


# ---- 5 · discrete distributions
def check_pmfs(binom_pmf, poisson_pmf) -> bool:
    """binom_pmf(k, n, p) y poisson_pmf(k, lam), a partir de las fórmulas del curso (usa math.comb, math.factorial)."""
    from scipy import stats

    res = []
    got, err = _safe(binom_pmf, 3, 10, 0.5)
    res.append(("binomial: 3 heads in 10 tosses = 120/1024", err is None and _close(got, 120 / 1024), err or f"got {_fmt(got)}"))
    got, err = _safe(poisson_pmf, 2, 3.0)
    res.append(("Poisson: 2 calls when λ = 3", err is None and _close(got, 9 * math.exp(-3) / 2), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(6)
    cases = [(int(rng.integers(0, n + 1)), n, float(rng.uniform(0.01, 0.99))) for n in rng.integers(1, 40, 30)]
    _cases(res, "30 binomial cases vs scipy", binom_pmf, cases, lambda k, n, p: stats.binom.pmf(k, n, p))
    cases = [(int(rng.integers(0, 15)), float(rng.uniform(0.1, 10))) for _ in range(30)]
    _cases(res, "30 Poisson cases vs scipy", poisson_pmf, cases, lambda k, l: stats.poisson.pmf(k, l))
    tot, err = _safe(lambda: sum(binom_pmf(k, 12, 0.3) for k in range(13)))
    res.append(("binomial PMF sums to 1 over k = 0..n", err is None and _close(tot, 1), err or f"sum = {_fmt(tot)}"))
    return _report("code-pmf", res)


# ---- 6 · exponential sampler
def check_exp_sampler(exp_sample) -> bool:
    """exp_sample(lam, size, rng) -> array de muestras de Exp(λ) construidas con rng.uniform (transformada inversa)."""
    from scipy import stats

    res = []
    for lam in (0.5, 2.0, 7.0):
        x, err = _safe(exp_sample, lam, 20000, np.random.default_rng(10))
        if err:
            res.append((f"λ = {lam}", False, err))
            continue
        x = np.asarray(x, float)
        probs = []
        if x.shape != (20000,):
            probs.append(f"shape {x.shape}, expected (20000,)")
        elif (x < 0).any():
            probs.append("negative values")
        else:
            if abs(x.mean() - 1 / lam) > 0.05 / lam:
                probs.append(f"mean {x.mean():.4f}, expected ≈ {1 / lam:.4f}")
            pv = stats.kstest(x, stats.expon(0, 1 / lam).cdf).pvalue
            if pv < 1e-3:
                probs.append(f"KS test rejects Exp({lam}) (p = {pv:.1e})")
        res.append((f"λ = {lam}: 20 000 extracciones tienen media 1/λ y pasan una prueba KS", not probs, "; ".join(probs)))
    a, e1 = _safe(exp_sample, 1.0, 5, np.random.default_rng(3))
    b, e2 = _safe(exp_sample, 1.0, 5, np.random.default_rng(3))
    res.append(("reproducible: same rng seed → same draws (use the rng argument)", e1 is None and e2 is None and _close(a, b), e1 or e2 or "draws differ"))
    return _report("code-expsample", res)


# ---- 7 · central limit theorem
def check_clt(standardized_means) -> bool:
    """standardized_means(samples, mu, sigma) -> one value per ROW: (row mean − μ)/(σ/√n), n = number of columns."""
    res = []
    S = np.array([[1, 2, 3, 6.0], [4, 4, 4, 4]])
    got, err = _safe(standardized_means, S, 3.0, 2.0)
    res.append(("2 rows of n = 4, μ = 3, σ = 2 → [0, 1]", err is None and _close(got, [0, 1]), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(7)
    cases = []
    for _ in range(15):
        m, n = int(rng.integers(2, 30)), int(rng.integers(1, 50))
        cases.append((rng.exponential(2, (m, n)), 2.0, 2.0))
    _cases(res, "15 random sample matrices", standardized_means, cases,
           lambda s, mu, sg: (s.mean(1) - mu) / (sg / np.sqrt(s.shape[1])))
    return _report("code-clt", res)


def run_clt(standardized_means, ns=(1, 2, 5, 30), m=20000, lam=1.0, seed=0):
    """Extrae m muestras de tamaño n de Exp(λ) para cada n, estandariza con TU función y compáralas con N(0, 1)."""
    import matplotlib.pyplot as plt
    from scipy import stats

    rng = np.random.default_rng(seed)
    fig, ax = plt.subplots(1, len(ns), figsize=(3.2 * len(ns), 3), sharey=True)
    grid = np.linspace(-4, 4, 200)
    for a, n in zip(np.atleast_1d(ax), ns):
        z = np.asarray(standardized_means(rng.exponential(1 / lam, (m, n)), 1 / lam, 1 / lam))
        a.hist(z, bins=np.linspace(-4, 4, 60), density=True, alpha=.6)
        a.plot(grid, stats.norm.pdf(grid), "r")
        within = [np.mean(np.abs(z) < k) for k in (1, 2, 3)]
        a.set_title(f"n = {n}\n" + " / ".join(f"{100 * w:.1f}%" for w in within), fontsize=9)
    fig.suptitle("Standardized means of Exp(λ) samples vs N(0, 1) · share within 1σ / 2σ / 3σ", fontsize=10)
    plt.tight_layout()
    plt.show()


# ---- 8 · A/B test
def _ref_ab(ca, na, cb, nb):
    from scipy import stats

    pa, pb, p = ca / na, cb / nb, (ca + cb) / (na + nb)
    t = (pa - pb) / math.sqrt(p * (1 - p) * (1 / na + 1 / nb))
    return t, 2 * stats.norm.sf(abs(t))


def check_ab(ab_test) -> bool:
    """ab_test(conv_a, n_a, conv_b, n_b) -> (t, p_value): estadístico del curso con la tasa conjunta, valor p normal bilateral."""
    res = []
    got, err = _safe(ab_test, 100, 1000, 130, 1000)
    ok = err is None and _close(got[0], _ref_ab(100, 1000, 130, 1000)[0], 1e-4)
    res.append(("100/1000 vs 130/1000: t ≈ −2.10 (sign: p_A − p_B)", ok, err or f"got t = {_fmt(got[0]) if got else got}"))
    if err is None:
        res.append(("… and p-value ≈ 0.036", _close(got[1], _ref_ab(100, 1000, 130, 1000)[1], 1e-4), f"got p = {_fmt(got[1])}"))
    got, err = _safe(ab_test, 50, 500, 50, 500)
    res.append(("identical rates → t = 0, p = 1", err is None and _close(got, [0, 1]), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(8)
    cases = []
    for _ in range(30):
        na, nb = int(rng.integers(200, 5000)), int(rng.integers(200, 5000))
        cases.append((int(rng.binomial(na, 0.1)), na, int(rng.binomial(nb, 0.12)), nb))
    _cases(res, "30 random experiments (t and p)", ab_test, cases, _ref_ab, tol=1e-5)
    return _report("code-ab", res)


def run_ab_simulation(ab_test, n=2000, p_a=0.10, p_b=0.10, reps=2000, alpha=0.05, seed=0):
    """Repite un experimento A/B muchas veces con TU ab_test; histograma de los valores p y proporción rechazada."""
    import matplotlib.pyplot as plt

    rng = np.random.default_rng(seed)
    ps = np.array([ab_test(int(rng.binomial(n, p_a)), n, int(rng.binomial(n, p_b)), n)[1] for _ in range(reps)])
    rej = np.mean(ps < alpha)
    plt.figure(figsize=(6, 3))
    plt.hist(ps, bins=20, range=(0, 1), alpha=.7)
    plt.axvline(alpha, color="r", ls="--", label=f"α = {alpha}")
    plt.title(f"p_A = {p_a}, p_B = {p_b}, n = {n} per group · H₀ rejected in {100 * rej:.1f}% of {reps} runs", fontsize=10)
    plt.xlabel("p-value")
    plt.legend()
    plt.tight_layout()
    plt.show()
    return rej


# ---- 9 · goodness of fit
def check_qq(qq_points) -> bool:
    """qq_points(x) -> (teórico, muestra): F⁻¹((i − 0.5)/n) de la normal ESTÁNDAR, y los datos ordenados."""
    from scipy import stats

    res = []
    x = np.array([3.0, -1.0, 0.5, 2.0])
    got, err = _safe(qq_points, x)
    if err:
        res.append(("4 points", False, err))
    else:
        th, sm = got
        res.append(("theoretical quantiles for n = 4 use p = 0.125, 0.375, 0.625, 0.875",
                    _close(th, stats.norm.ppf([0.125, 0.375, 0.625, 0.875])), f"got {_fmt(th)}"))
        res.append(("sample quantiles = sorted data", _close(sm, np.sort(x)), f"got {_fmt(sm)}"))
    rng = np.random.default_rng(9)
    bad = 0
    for _ in range(10):
        xx = rng.gamma(2, 3, int(rng.integers(5, 200)))
        got, err = _safe(qq_points, xx)
        if err:
            bad = err
            break
        n = len(xx)
        bad += not (_close(got[0], stats.norm.ppf((np.arange(1, n + 1) - .5) / n)) and _close(got[1], np.sort(xx)))
    res.append(("10 random samples", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches"))
    return _report("code-qq", res)


def check_ks(ks_statistic) -> bool:
    """ks_statistic(x, cdf) -> D = sup_x |Fₙ(x) − F(x)|; cdf es una función vectorizada como stats.norm(0, 1).cdf."""
    from scipy import stats

    res = []
    x = np.array([0.1, 0.4, 0.7])
    got, err = _safe(ks_statistic, x, stats.uniform(0, 1).cdf)
    res.append(("[0.1, 0.4, 0.7] vs U(0, 1): D = 0.3", err is None and _close(got, 0.3), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(12)
    cases = [(rng.normal(rng.uniform(-1, 1), 1, int(rng.integers(5, 300))), stats.norm(0, 1).cdf) for _ in range(20)]
    _cases(res, "20 random samples vs scipy.stats.kstest", ks_statistic, cases, lambda xx, F: stats.kstest(xx, F).statistic)
    return _report("code-ks", res)


# ---- 10 · metrics
def _ref_counts(yt, yp):
    yt, yp = np.asarray(yt), np.asarray(yp)
    return (int(((yt == 1) & (yp == 1)).sum()), int(((yt == 0) & (yp == 1)).sum()),
            int(((yt == 0) & (yp == 0)).sum()), int(((yt == 1) & (yp == 0)).sum()))


def _div(a, b):
    return a / b if b else 0.0


def _ref_metrics(vp, fp, vn, fn):
    p, r = _div(vp, vp + fp), _div(vp, vp + fn)
    return {"exactitud": _div(vp + vn, vp + fp + vn + fn), "precision": p, "sensibilidad": r,
            "especificidad": _div(vn, vn + fp), "vpn": _div(vn, vn + fn), "f1": _div(2 * p * r, p + r)}


def check_metrics(confusion_counts, metrics) -> bool:
    """confusion_counts(y_true, y_pred) -> (vp, fp, vn, fn), clase positiva = 1.
    metrics(vp, fp, vn, fn) -> diccionario con las claves exactitud, precision, sensibilidad, especificidad, vpn, f1 (0.0 cuando un denominador es 0)."""
    res = []
    yt = [1, 1, 1, 0, 0, 0, 0, 1]
    yp = [1, 0, 1, 0, 1, 0, 0, 1]
    got, err = _safe(confusion_counts, np.array(yt), np.array(yp))
    res.append(("hand example → (vp, fp, vn, fn) = (3, 1, 3, 1)", err is None and tuple(int(v) for v in got) == (3, 1, 3, 1), err or f"got {got}"))
    rng = np.random.default_rng(13)
    bad = 0
    for _ in range(20):
        a, b = rng.integers(0, 2, 100), rng.integers(0, 2, 100)
        got, err = _safe(confusion_counts, a, b)
        if err:
            bad = err
            break
        bad += tuple(int(v) for v in got) != _ref_counts(a, b)
    res.append(("20 random label vectors", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches"))
    for args, name in [((40, 10, 45, 5), "VP 40, FP 10, VN 45, FN 5"), ((0, 0, 50, 10), "un modelo que nunca predice positivo (0/0 → 0.0)")]:
        got, err = _safe(metrics, *args)
        if err:
            res.append((name, False, err))
            continue
        ref = _ref_metrics(*args)
        wrong = [k for k in ref if k not in got or not _close(got[k], ref[k])]
        res.append((name, not wrong, f"wrong or missing: {wrong}"))
    return _report("code-metrics", res)


def check_fbeta(fbeta) -> bool:
    """fbeta(precision, recall, beta) -> Fβ-Score (0.0 cuando precisión y sensibilidad son ambas 0)."""
    res = []
    for args, exp_, name in [((0.8, 0.8, 1), 0.8, "β = 1 is F1"), ((0.5, 1.0, 2), 2.5 / 3, "P 0.5, R 1.0, β = 2"),
                             ((0.5, 1.0, 0.5), 1.25 * 0.5 / 1.125, "P 0.5, R 1.0, β = 0.5"), ((0, 0, 2), 0.0, "P = R = 0 → 0")]:
        got, err = _safe(fbeta, *args)
        res.append((f"{name} → {exp_:.4f}", err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    from sklearn.metrics import fbeta_score, precision_score, recall_score

    rng = np.random.default_rng(14)
    bad = 0
    for _ in range(20):
        a, b = rng.integers(0, 2, 80), rng.integers(0, 2, 80)
        beta = float(rng.uniform(0.2, 4))
        got, err = _safe(fbeta, precision_score(a, b), recall_score(a, b), beta)
        if err:
            bad = err
            break
        bad += not _close(got, fbeta_score(a, b, beta=beta))
    res.append(("20 random cases vs sklearn.fbeta_score", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches"))
    return _report("code-fbeta", res)


def check_f1_averages(f1_averages) -> bool:
    """f1_averages(cm) -> {'macro', 'micro', 'weighted'}; cm[i, j] = muestras de la clase REAL i predichas como clase j."""
    from sklearn.metrics import confusion_matrix, f1_score

    res = []
    rng = np.random.default_rng(15)
    for trial in range(12):
        k = int(rng.integers(2, 6))
        yt = rng.choice(k, 300, p=rng.dirichlet(np.ones(k)))
        yp = np.where(rng.random(300) < 0.6, yt, rng.integers(0, k, 300))
        cm = confusion_matrix(yt, yp, labels=range(k))
        got, err = _safe(f1_averages, cm)
        name = f"{k} classes, imbalanced" if trial < 11 else f"{k} classes"
        if err:
            res.append((name, False, err))
            break
        wrong = [a for a in ("macro", "micro", "weighted")
                 if a not in got or not _close(got[a], f1_score(yt, yp, average=a, labels=range(k), zero_division=0))]
        if wrong or trial in (0, 11):
            res.append((name + " vs sklearn.f1_score", not wrong, f"wrong: {wrong}"))
        if wrong:
            break
    return _report("code-f1multi", res)


# ---- 11 · entropy
def _ref_H(p, base=2):
    p = np.asarray(p, float)
    p = p[p > 0]
    return float(-(p * np.log(p)).sum() / np.log(base))


def check_entropy(entropy) -> bool:
    """entropy(p, base=2) -> −Σ pᵢ log_b pᵢ, with 0·log 0 = 0."""
    res = []
    for args, exp_, name in [(([0.5, 0.5],), 1.0, "fair coin = 1 bit"), (([1.0, 0.0],), 0.0, "certain outcome = 0 (0·log 0 = 0)"),
                             (([0.25] * 4,), 2.0, "uniform over 4 = log₂ 4 = 2 bits"), (([0.5, 0.5], math.e), math.log(2), "fair coin in nats = ln 2")]:
        got, err = _safe(entropy, *[np.array(args[0]), *args[1:]])
        res.append((name, err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(16)
    _cases(res, "20 random distributions", entropy, [(rng.dirichlet(np.ones(int(rng.integers(2, 10)))),) for _ in range(20)], _ref_H)
    return _report("code-entropy", res)


def check_cross_entropy(cross_entropy, log_loss) -> bool:
    """cross_entropy(p, q) -> −Σ pᵢ log₂ qᵢ (forma del curso, en bits).
    log_loss(y, y_hat) -> −(1/N) Σ [y log ŷ + (1 − y) log(1 − ŷ)] (logaritmo natural), como en sklearn."""
    from sklearn.metrics import log_loss as sk_ll

    res = []
    got, err = _safe(cross_entropy, np.array([1.0, 0, 0]), np.array([0.5, 0.25, 0.25]))
    res.append(("verdad en codificación one-hot, q = 0.5 en la clase correcta → 1 bit", err is None and _close(got, 1.0), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(17)
    cases = []
    for _ in range(20):
        k = int(rng.integers(2, 8))
        cases.append((rng.dirichlet(np.ones(k)), rng.dirichlet(np.ones(k))))
    _cases(res, "20 random (p, q)", cross_entropy, cases, lambda p, q: float(-(p * np.log2(q)).sum()))
    if not res[-1][1]:
        pass
    else:
        p, q = cases[0]
        a, _ = _safe(cross_entropy, p, q)
        b, _ = _safe(cross_entropy, q, p)
        res.append(("asymmetric: H(p, q) ≠ H(q, p) for random p, q", not _close(a, b), "they came out equal"))
    got, err = _safe(log_loss, np.array([1]), np.array([0.01]))
    res.append(("log_loss([1], [0.01]) ≈ 4.61", err is None and _close(got, -math.log(0.01)), err or f"got {_fmt(got)}"))
    y = rng.integers(0, 2, 200)
    yh = np.clip(rng.uniform(0, 1, 200), 0.01, 0.99)
    got, err = _safe(log_loss, y, yh)
    res.append(("200 random predictions vs sklearn.log_loss", err is None and _close(got, sk_ll(y, yh)), err or f"got {_fmt(got)}"))
    return _report("code-xent", res)


# ---- 12 · R²
def check_r2(r2_score) -> bool:
    """r2_score(y, y_hat) -> 1 − Σ(y − ŷ)² / Σ(y − ȳ)²."""
    from sklearn.metrics import r2_score as sk_r2

    res = []
    for args, exp_, name in [(([2, 4, 6], [3, 4, 5]), 0.75, "hand example = 0.75"), (([2, 4, 6], [4, 4, 4]), 0.0, "always predicting the mean = 0"),
                             (([2, 4, 6], [6, 4, 2]), -3.0, "worse than the mean → negative (−3)")]:
        got, err = _safe(r2_score, *map(np.array, args))
        res.append((name, err is None and _close(got, exp_), err or f"got {_fmt(got)}"))
    rng = np.random.default_rng(18)
    cases = [(y, y + rng.normal(0, 1, y.size)) for y in (rng.normal(0, 3, int(rng.integers(5, 100))) for _ in range(20))]
    _cases(res, "20 random cases vs sklearn.r2_score", r2_score, cases, sk_r2)
    return _report("code-r2", res)


# ------------------------------------------------------------- solutions
SOLUTIONS = {
    "code-atleastone": '''def p_at_least_one(probs):
    # complementario de "ninguno ocurre"; la independencia permite multiplicar (regla del producto)
    return 1 - np.prod([1 - p for p in probs])''',
    "code-bayes": '''def posterior(prior, sensitivity, specificity):
    p_pos = sensitivity * prior + (1 - specificity) * (1 - prior)   # total probability
    return sensitivity * prior / p_pos''',
    "code-moments": '''def expectation(values, probs):
    return np.sum(values * probs)

def variance(values, probs):
    mu = expectation(values, probs)
    return np.sum(probs * (values - mu) ** 2)''',
    "code-pearson": '''def pearson_r(x, y):
    dx, dy = x - x.mean(), y - y.mean()
    return np.sum(dx * dy) / (np.sqrt(np.sum(dx ** 2)) * np.sqrt(np.sum(dy ** 2)))''',
    "code-zscore": '''def zscore(x):
    return (x - x.mean()) / x.std()          # np.std uses ddof=0 by default''',
    "code-pmf": '''def binom_pmf(k, n, p):
    return math.comb(n, k) * p ** k * (1 - p) ** (n - k)

def poisson_pmf(k, lam):
    return lam ** k * math.exp(-lam) / math.factorial(k)''',
    "code-expsample": '''def exp_sample(lam, size, rng):
    u = rng.uniform(0, 1, size)
    return -np.log(1 - u) / lam              # inverse of F(x) = 1 − e^(−λx)''',
    "code-clt": '''def standardized_means(samples, mu, sigma):
    n = samples.shape[1]
    return (samples.mean(axis=1) - mu) / (sigma / np.sqrt(n))''',
    "code-ab": '''def ab_test(conv_a, n_a, conv_b, n_b):
    pa, pb = conv_a / n_a, conv_b / n_b
    p = (conv_a + conv_b) / (n_a + n_b)                     # tasa conjunta
    t = (pa - pb) / np.sqrt(p * (1 - p) * (1 / n_a + 1 / n_b))
    p_value = 2 * stats.norm.sf(abs(t))                     # bilateral, aproximación normal
    return t, p_value''',
    "code-qq": '''def qq_points(x):
    n = len(x)
    p = (np.arange(1, n + 1) - 0.5) / n
    return stats.norm.ppf(p), np.sort(x)''',
    "code-ks": '''def ks_statistic(x, cdf):
    xs = np.sort(x)
    n = len(xs)
    F = cdf(xs)
    i = np.arange(1, n + 1)
    # la CDF empírica salta en cada punto: comprueba justo después de (i/n) y justo antes de ((i-1)/n)
    return max(np.max(i / n - F), np.max(F - (i - 1) / n))''',
    "code-metrics": '''def confusion_counts(y_true, y_pred):
    vp = np.sum((y_true == 1) & (y_pred == 1))
    fp = np.sum((y_true == 0) & (y_pred == 1))
    vn = np.sum((y_true == 0) & (y_pred == 0))
    fn = np.sum((y_true == 1) & (y_pred == 0))
    return vp, fp, vn, fn

def metrics(vp, fp, vn, fn):
    div = lambda a, b: a / b if b else 0.0
    p, r = div(vp, vp + fp), div(vp, vp + fn)
    return {"exactitud": div(vp + vn, vp + fp + vn + fn), "precision": p, "sensibilidad": r,
            "especificidad": div(vn, vn + fp), "vpn": div(vn, vn + fn), "f1": div(2 * p * r, p + r)}''',
    "code-fbeta": '''def fbeta(precision, recall, beta):
    b2 = beta ** 2
    den = b2 * precision + recall
    return (1 + b2) * precision * recall / den if den else 0.0''',
    "code-f1multi": '''def f1_averages(cm):
    cm = np.asarray(cm, float)
    tp = np.diag(cm)
    fp = cm.sum(0) - tp                     # predicha como i, pero no es i
    fn = cm.sum(1) - tp                     # realmente i, pero no detectada
    den = 2 * tp + fp + fn
    f1 = np.divide(2 * tp, den, out=np.zeros_like(tp), where=den > 0)
    support = cm.sum(1)
    return {"macro": f1.mean(),
            "micro": tp.sum() / (tp.sum() + 0.5 * (fp.sum() + fn.sum())),
            "weighted": np.sum(f1 * support / support.sum())}''',
    "code-entropy": '''def entropy(p, base=2):
    p = np.asarray(p, float)
    p = p[p > 0]                            # 0·log 0 = 0
    return -np.sum(p * np.log(p)) / np.log(base)''',
    "code-xent": '''def cross_entropy(p, q):
    return -np.sum(p * np.log2(q))

def log_loss(y, y_hat):
    return -np.mean(y * np.log(y_hat) + (1 - y) * np.log(1 - y_hat))''',
    "code-r2": '''def r2_score(y, y_hat):
    return 1 - np.sum((y - y_hat) ** 2) / np.sum((y - y.mean()) ** 2)''',
}


def show_solution(cid: str) -> None:
    """Muestra una solución de referencia. Si aún no habías superado el ejercicio, cuenta como fallo."""
    if not _P.get(cid, {}).get("last"):
        _record(cid, False)
    print(SOLUTIONS[cid])


print(f"pe_quiz ready · {len(BANK)} questions, {len(CODE)} coding exercises · "
      f"{'interactive widgets' if HAS_WIDGETS else 'TEXT MODE (pip install ipywidgets for widgets)'} · progress file: {PROGRESS_FILE.name}")
