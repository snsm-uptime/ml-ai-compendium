"""Motor de preguntas y verificadores de ejercicios de la guía de estudio de Big Data Science.

API pública que usa el cuaderno:

    quiz(topic)            muestra las preguntas de un tema
    exam(n=20, seed=None)  examen mixto, calificado al final, que da más peso a tus puntos débiles
    progress()             marcador por tema y conceptos que repasar
    answer(qid, response)  respuesta en modo texto cuando ipywidgets no está disponible
    reset_progress(True)   borra el progreso guardado

    check_*(...)           ejercicios de programación calificados automáticamente (ver cada docstring)
    run_*(...)             funciones auxiliares que ejecutan tu código de ejercicio en una tarea mayor

El progreso se guarda en ``progreso.json``, junto a este archivo, así que sobrevive a los reinicios del kernel.
Aviso: las soluciones de referencia están en este archivo.
"""

from __future__ import annotations

import html
import json
import random
import re
import time
import zlib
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

from bds_bank import BANK, TOPICS

_BY_ID = {q["id"]: q for q in BANK}
assert len(_BY_ID) == len(BANK), "duplicate question ids"

CODE = {
    "code-knn": ("supervisado", "KNN from scratch", ["k-vecinos-mas-cercanos"]),
    "code-kfold": ("evaluacion", "k-fold indices", ["validacion-cruzada"]),
    "code-kmeans": ("no_supervisado", "One k-means step", ["k-medias"]),
    "code-pca": ("no_supervisado", "PCA via the covariance matrix", ["analisis-de-componentes-principales"]),
    "code-qlearning": ("refuerzo", "Q-learning update", ["q-learning"]),
    "code-neuron": ("profundo", "Artificial neuron", ["red-neuronal-artificial"]),
    "code-conv2d": ("profundo", "2-D convolution", ["red-neuronal-convolucional"]),
    "code-tokenize": ("pln", "Tokenizer", ["tokenizacion"]),
    "code-stem": ("pln", "Toy stemmer", ["lematizacion-y-stemming"]),
    "code-sentiment": ("pln", "Lexicon sentiment", ["analisis-de-sentimientos"]),
    "code-iou": ("vision", "Intersection over Union", ["deteccion-de-objetos"]),
    "code-mapreduce": ("big_data", "MapReduce word count", ["mapreduce"]),
    "code-mapreduce-max": ("big_data", "MapReduce max temperature", ["mapreduce"]),
    "code-replication": ("big_data", "HDFS-style block placement", ["almacenamiento-distribuido"]),
    "code-fairness": ("etica", "Selection rate per group", ["sesgo-algoritmico"]),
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


def exam(n: int = 20, seed: int | None = None, topics=None) -> None:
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


# ---- 3 · KNN
def _ref_knn(X, y, x, k):
    d = np.linalg.norm(np.asarray(X, float) - np.asarray(x, float), axis=1)
    idx = np.argsort(d, kind="stable")[:k]
    vals, counts = np.unique(np.asarray(y)[idx], return_counts=True)
    return vals[np.argmax(counts)]


def check_knn(knn_predict) -> bool:
    """knn_predict(X_train, y_train, x, k) -> predicted label (majority among the k nearest, Euclidean)."""
    res = []
    X = np.array([[0, 0], [1, 0], [0, 3], [2, 2], [3, 1]], float)
    y = np.array([0, 0, 1, 1, 1])
    for k, exp in [(1, 0), (3, 0), (5, 1)]:
        got, err = _safe(knn_predict, X, y, np.array([1.2, 1.0]), k)
        res.append((f"hand example, k={k} (expect {exp})", err is None and got == exp, err or f"got {got}"))
    rng = np.random.default_rng(7)
    bad = 0
    for trial in range(40):
        Xr = rng.normal(size=(30, 3))
        yr = rng.integers(0, 2, 30)
        k = int(rng.choice([1, 3, 5, 7]))
        x = rng.normal(size=3)
        got, err = _safe(knn_predict, Xr, yr, x, k)
        if err:
            res.append(("40 random cases", False, err))
            break
        bad += got != _ref_knn(Xr, yr, x, k)
    else:
        res.append(("40 random cases (2 classes, odd k)", bad == 0, f"{bad} mismatches"))
    return _report("code-knn", res)


# ---- 4 · k-fold
def check_kfold(kfold_indices) -> bool:
    """kfold_indices(n, k) -> list of k pairs (train_idx, val_idx) over range(n)."""
    res = []
    for n, k in [(10, 5), (12, 4), (7, 7), (101, 5)]:
        out, err = _safe(kfold_indices, n, k)
        name = f"n={n}, k={k}"
        if err:
            res.append((name, False, err))
            continue
        try:
            folds = [(np.asarray(tr, int), np.asarray(va, int)) for tr, va in out]
        except Exception as e:
            res.append((name, False, f"devuelve una lista de pares (train, val) ({e})"))
            continue
        allval = np.concatenate([va for _, va in folds])
        sizes = [len(va) for _, va in folds]
        problems = []
        if len(folds) != k:
            problems.append(f"{len(folds)} folds instead of {k}")
        if sorted(allval.tolist()) != list(range(n)):
            problems.append("cada índice debe estar en exactamente un bloque de validación")
        if sizes and max(sizes) - min(sizes) > 1:
            problems.append(f"los tamaños de los bloques deben diferir como máximo en 1; se obtuvo {sizes}")
        for tr, va in folds:
            if set(tr.tolist()) != set(range(n)) - set(va.tolist()):
                problems.append("train debe contener exactamente los índices que no están en la validación de ese bloque")
                break
        res.append((name, not problems, "; ".join(problems)))
    return _report("code-kfold", res)


# ---- 5 · k-means and PCA
def _ref_kmeans_step(X, C):
    d = ((X[:, None, :] - C[None, :, :]) ** 2).sum(-1)
    lab = d.argmin(1)
    newC = C.copy().astype(float)
    for j in range(len(C)):
        if (lab == j).any():
            newC[j] = X[lab == j].mean(0)
    return lab, newC


def check_kmeans_step(kmeans_step) -> bool:
    """kmeans_step(X, centroids) -> (labels, new_centroids). Empty cluster: keep its old centroid."""
    res = []
    X = np.array([[1, 2], [3, 4], [5, 0], [10, 10], [11, 9]], float)
    C = np.array([[2, 2], [10, 9]], float)
    out, err = _safe(kmeans_step, X, C.copy())
    if err:
        res.append(("hand example", False, err))
    else:
        lab, newC = out
        ok = np.array_equal(np.asarray(lab), [0, 0, 0, 1, 1]) and np.allclose(newC, [[3, 2], [10.5, 9.5]])
        res.append(("hand example: centroids (3,2) and (10.5,9.5)", ok, f"got labels {lab}, centroids {np.round(newC, 3).tolist()}"))
    out, err = _safe(kmeans_step, X, np.array([[2, 2], [10, 9], [100, 100]], float))
    if err:
        res.append(("empty cluster keeps its centroid", False, err))
    else:
        res.append(("empty cluster keeps its centroid", np.allclose(out[1][2], [100, 100]), f"got {out[1][2]}"))
    rng = np.random.default_rng(3)
    bad = 0
    for _ in range(25):
        Xr = rng.normal(size=(40, 2))
        Cr = rng.normal(size=(3, 2))
        out, err = _safe(kmeans_step, Xr, Cr.copy())
        if err:
            bad = err
            break
        rl, rc = _ref_kmeans_step(Xr, Cr)
        bad += not (np.array_equal(np.asarray(out[0]), rl) and np.allclose(out[1], rc))
    res.append(("25 random cases", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches"))
    return _report("code-kmeans", res)


def run_kmeans(kmeans_step, X, k, iters=10, seed=0):
    """Itera tu kmeans_step desde k puntos de datos aleatorios; devuelve (etiquetas, centroides, inercia por iteración)."""
    rng = np.random.default_rng(seed)
    C = X[rng.choice(len(X), k, replace=False)].astype(float)
    hist = []
    for _ in range(iters):
        lab, C = kmeans_step(X, C)
        lab = np.asarray(lab)
        hist.append(float(((X - C[lab]) ** 2).sum()))
    return lab, C, hist


def check_pca(pca) -> bool:
    """pca(X, n_components) -> (Z, explained_variance_ratio). Center X, use the covariance matrix's eigenvectors."""
    from sklearn.datasets import load_wine
    from sklearn.decomposition import PCA
    from sklearn.preprocessing import StandardScaler

    res = []
    Xs = StandardScaler().fit_transform(load_wine().data)
    for nc in (2, 5):
        out, err = _safe(pca, Xs.copy(), nc)
        name = f"wine data, {nc} components"
        if err:
            res.append((name, False, err))
            continue
        Z, ratio = np.asarray(out[0]), np.asarray(out[1])
        ref = PCA(nc).fit(Xs)
        Zr = ref.transform(Xs)
        probs = []
        if Z.shape != Zr.shape:
            probs.append(f"Z has shape {Z.shape}, expected {Zr.shape}")
        elif not all(np.allclose(Z[:, j], Zr[:, j], atol=1e-6) or np.allclose(Z[:, j], -Zr[:, j], atol=1e-6) for j in range(nc)):
            probs.append("la proyección difiere (los cambios de signo están bien; revisa el centrado y el orden de los autovectores)")
        if ratio.shape != (nc,) or not np.allclose(ratio, ref.explained_variance_ratio_, atol=1e-6):
            probs.append(f"explained ratio {np.round(ratio, 4)} vs expected {np.round(ref.explained_variance_ratio_, 4)}")
        res.append((name, not probs, "; ".join(probs)))
    return _report("code-pca", res)


# ---- 6 · Q-learning
def _ref_q(Q, s, a, r, s2, alpha, gamma, done):
    Q = Q.copy()
    target = r if done else r + gamma * Q[s2].max()
    Q[s, a] += alpha * (target - Q[s, a])
    return Q


def _apply_update(fn, Q, *args):
    Qc = Q.copy()
    out = fn(Qc, *args)
    return np.asarray(out if out is not None else Qc, float)


def check_q_update(q_update) -> bool:
    """q_update(Q, s, a, r, s_next, alpha, gamma, done) -> updated Q table (array states × actions)."""
    res = []
    Q = np.zeros((3, 2))
    Q[0, 1] = 2.0
    Q[1] = [4.0, 1.0]
    out, err = _safe(_apply_update, q_update, Q, 0, 1, 1.0, 1, 0.5, 0.9, False)
    res.append(("worked example: 2 → 3.3", err is None and np.isclose(out[0, 1], 3.3), err or f"got {None if out is None else out[0, 1]}"))
    out, err = _safe(_apply_update, q_update, Q, 0, 1, 1.0, 1, 0.5, 0.9, True)
    res.append(("terminal step ignores the future: 2 → 1.5", err is None and np.isclose(out[0, 1], 1.5), err or f"got {None if out is None else out[0, 1]}"))
    if err is None:
        changed = np.argwhere(~np.isclose(out, Q))
        res.append(("only Q[s, a] changes", len(changed) <= 1 and (len(changed) == 0 or tuple(changed[0]) == (0, 1)), f"changed cells {changed.tolist()}"))
    rng = np.random.default_rng(11)
    bad = 0
    for _ in range(30):
        Qr = rng.normal(size=(5, 4))
        args = (int(rng.integers(5)), int(rng.integers(4)), float(rng.normal()), int(rng.integers(5)),
                float(rng.uniform(0.05, 1)), float(rng.uniform(0, 0.99)), bool(rng.integers(2)))
        out, err = _safe(_apply_update, q_update, Qr, *args)
        if err:
            bad = err
            break
        bad += not np.allclose(out, _ref_q(Qr, *args))
    res.append(("30 random updates", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches"))
    return _report("code-qlearning", res)


GRID = [
    "S...",
    ".#.X",
    "...X",
    "X..G",
]  # S start, G goal (+1), X pit (−1), # wall


def run_gridworld(q_update, episodes=600, alpha=0.5, gamma=0.9, eps=0.2, seed=0, plot=True):
    """Entrena tu q_update en un mundo de cuadrícula 4×4 con exploración ε-greedy y muestra la política aprendida."""
    rng = np.random.default_rng(seed)
    H, Wd = len(GRID), len(GRID[0])
    moves = [(-1, 0), (0, 1), (1, 0), (0, -1)]
    arrows = "↑→↓←"
    sid = lambda r, c: r * Wd + c
    Q = np.zeros((H * Wd, 4))

    def step(r, c, a):
        nr, nc = r + moves[a][0], c + moves[a][1]
        if not (0 <= nr < H and 0 <= nc < Wd) or GRID[nr][nc] == "#":
            nr, nc = r, c
        cell = GRID[nr][nc]
        if cell == "G":
            return nr, nc, 1.0, True
        if cell == "X":
            return nr, nc, -1.0, True
        return nr, nc, -0.04, False

    returns = []
    for _ in range(episodes):
        r, c, total = 0, 0, 0.0
        for _t in range(50):
            s = sid(r, c)
            a = int(rng.integers(4)) if rng.random() < eps else int(np.argmax(Q[s]))
            nr, nc, rew, done = step(r, c, a)
            Q = _apply_update(q_update, Q, s, a, rew, sid(nr, nc), alpha, gamma, done)
            total += rew
            r, c = nr, nc
            if done:
                break
        returns.append(total)

    lines = []
    for r in range(H):
        row = ""
        for c in range(Wd):
            ch = GRID[r][c]
            row += f" {ch} " if ch in "#GX" else f" {arrows[int(np.argmax(Q[sid(r, c)]))]} "
        lines.append(row)
    print("Greedy policy learned (# wall, X pit, G goal):")
    print("\n".join(lines))
    r, c, path = 0, 0, ["(0,0)"]
    for _ in range(20):
        r, c, _rew, done = step(r, c, int(np.argmax(Q[sid(r, c)])))
        path.append(f"({r},{c})")
        if done:
            break
    reached = GRID[r][c] == "G"
    print("Greedy path from S:", " → ".join(path), "✅ reaches the goal" if reached else "❌ no llega a la meta")
    if plot:
        import matplotlib.pyplot as plt

        fig, ax = plt.subplots(1, 2, figsize=(11, 3.4))
        w = 25
        ax[0].plot(np.convolve(returns, np.ones(w) / w, mode="valid"))
        ax[0].set(title="Return per episode (moving average)", xlabel="episode", ylabel="return")
        V = Q.max(1).reshape(H, Wd)
        im = ax[1].imshow(V, cmap="viridis")
        for rr in range(H):
            for cc in range(Wd):
                ax[1].text(cc, rr, GRID[rr][cc] if GRID[rr][cc] in "#GX" else f"{V[rr, cc]:.2f}", ha="center", va="center", color="w", fontsize=9)
        ax[1].set(title="max_a Q(s, a)", xticks=[], yticks=[])
        fig.colorbar(im, ax=ax[1])
        plt.tight_layout()
        plt.show()
    return Q


# ---- 7 · neuron and convolution
def check_neuron(neuron) -> bool:
    """neuron(x, w, b, activation) -> float, con activation 'relu' o 'sigmoid'."""
    res = []
    cases = [([1, 2], [0.5, -1], 0.5, "relu", 0.0), ([2, 1], [1, -2], 0.0, "sigmoid", 0.5),
             ([1, 1, 1], [1, 2, 3], -1.0, "relu", 5.0), ([0.5], [2.0], 1.0, "sigmoid", 1 / (1 + np.exp(-2)))]
    for x, w, b, act, exp in cases:
        got, err = _safe(neuron, np.array(x, float), np.array(w, float), b, act)
        res.append((f"x={x}, w={w}, b={b}, {act} → {exp:.4f}", err is None and np.isclose(float(got), exp), err or f"got {got}"))
    return _report("code-neuron", res)


def _ref_conv(img, k):
    H, Wd = img.shape
    kh, kw = k.shape
    out = np.empty((H - kh + 1, Wd - kw + 1))
    for i in range(out.shape[0]):
        for j in range(out.shape[1]):
            out[i, j] = (img[i:i + kh, j:j + kw] * k).sum()
    return out


def check_conv2d(conv2d) -> bool:
    """conv2d(image, kernel) -> mapa de características 'valid': paso 1, sin relleno, sin invertir el núcleo (como en las librerías de CNN)."""
    res = []
    img = np.arange(16, dtype=float).reshape(4, 4)
    k = np.array([[1, 0], [0, -1]], float)
    got, err = _safe(conv2d, img, k)
    res.append(("4×4 image, 2×2 kernel → 3×3 map of −5", err is None and np.allclose(got, np.full((3, 3), -5.0)), err or f"got {np.asarray(got).tolist() if got is not None else got}"))
    rng = np.random.default_rng(5)
    bad = 0
    for _ in range(15):
        im = rng.normal(size=(int(rng.integers(5, 9)), int(rng.integers(5, 9))))
        kk = rng.normal(size=(3, 3))
        got, err = _safe(conv2d, im, kk)
        if err:
            bad = err
            break
        got = np.asarray(got)
        bad += got.shape != _ref_conv(im, kk).shape or not np.allclose(got, _ref_conv(im, kk))
    res.append(("15 random images, 3×3 kernels", bad == 0, bad if isinstance(bad, str) else f"{bad} mismatches (shape or values)"))
    return _report("code-conv2d", res)


# ---- 8 · NLP
def check_tokenize(tokenize) -> bool:
    """tokenize(text) -> list of lowercase word tokens; punctuation dropped, accents kept, digits kept."""
    res = []
    cases = {
        "¡Hola, Mundo!": ["hola", "mundo"],
        "El Big Data crece... ¿y la IA?": ["el", "big", "data", "crece", "y", "la", "ia"],
        "Análisis de sentimientos: 100% útil.": ["análisis", "de", "sentimientos", "100", "útil"],
        "  espacios   múltiples\tytabs\n": ["espacios", "múltiples", "ytabs"],
    }
    for text, exp in cases.items():
        got, err = _safe(tokenize, text)
        res.append((repr(text), err is None and list(got or []) == exp, err or f"got {got}, expected {exp}"))
    return _report("code-tokenize", res)


SUFFIXES = ["amientos", "imientos", "amiento", "imiento", "aciones", "ación", "mente", "ando", "iendo", "ados", "idos", "ado", "ido", "es", "s"]


def _ref_stem(word):
    for suf in sorted(SUFFIXES, key=len, reverse=True):
        if word.endswith(suf) and len(word) - len(suf) >= 3:
            return word[: -len(suf)]
    return word


def check_stem(stem) -> bool:
    """stem(word) -> quita el sufijo MÁS LARGO de SUFFIXES que deje al menos 3 letras; si no, devuelve la palabra."""
    words = ["procesamiento", "corriendo", "rápidamente", "datos", "clasificaciones", "mes", "entrenado", "redes", "big", "conocimientos"]
    res = []
    for w in words:
        got, err = _safe(stem, w)
        res.append((f"{w} → {_ref_stem(w)}", err is None and got == _ref_stem(w), err or f"got {got!r}"))
    return _report("code-stem", res)


def check_sentiment(polarity) -> bool:
    """polarity(tokens, lexicon) -> 'positiva' | 'negativa' | 'neutra' según el signo de la suma de puntuaciones."""
    lex = {"bueno": 1, "excelente": 2, "útil": 1, "malo": -1, "terrible": -2, "lento": -1}
    cases = [(["el", "curso", "es", "excelente"], "positiva"), (["servicio", "terrible", "y", "lento"], "negativa"),
             (["hoy", "es", "martes"], "neutra"), (["bueno", "pero", "lento"], "neutra"), (["útil", "pero", "terrible"], "negativa")]
    res = []
    for toks, exp in cases:
        got, err = _safe(polarity, toks, lex)
        res.append((f"{' '.join(toks)} → {exp}", err is None and got == exp, err or f"got {got!r}"))
    return _report("code-sentiment", res)


# ---- 9 · vision
def _ref_iou(a, b):
    ix = max(0.0, min(a[2], b[2]) - max(a[0], b[0]))
    iy = max(0.0, min(a[3], b[3]) - max(a[1], b[1]))
    inter = ix * iy
    union = (a[2] - a[0]) * (a[3] - a[1]) + (b[2] - b[0]) * (b[3] - b[1]) - inter
    return inter / union


def check_iou(iou) -> bool:
    """iou(box_a, box_b) -> float; las cajas son (x1, y1, x2, y2) con x2 > x1 e y2 > y1."""
    cases = [((0, 0, 2, 2), (1, 1, 3, 3), "partial overlap"), ((0, 0, 2, 2), (0, 0, 2, 2), "identical"),
             ((0, 0, 1, 1), (2, 2, 3, 3), "disjoint"), ((0, 0, 1, 1), (1, 0, 2, 1), "touching edges"),
             ((0, 0, 4, 4), (1, 1, 2, 2), "one inside the other"), ((0, 0, 2, 1), (1, -1, 3, 3), "crossing")]
    res = []
    for a, b, name in cases:
        got, err = _safe(iou, a, b)
        exp = _ref_iou(a, b)
        res.append((f"{name}: {a} vs {b} → {exp:.4f}", err is None and np.isclose(float(got), exp), err or f"got {got}"))
    return _report("code-iou", res)


# ---- 10 · Big Data
def run_mapreduce(map_fn, reduce_fn, docs, n_nodes=4, n_reducers=3, block_size=50, verbose=True):
    """Ejecuta un trabajo MapReduce en un clúster simulado: bloques → map en cada nodo → mezcla por clave → reduce."""
    blocks = [docs[i:i + block_size] for i in range(0, len(docs), block_size)]
    node_of = {b: b % n_nodes for b in range(len(blocks))}
    mapped = defaultdict(list)
    for b, node in node_of.items():
        for doc in blocks[b]:
            mapped[node].extend(map_fn(doc))
    shuffled = [defaultdict(list) for _ in range(n_reducers)]
    moved = 0
    for pairs in mapped.values():
        for key, val in pairs:
            shuffled[zlib.crc32(str(key).encode()) % n_reducers][key].append(val)
            moved += 1
    result = {}
    for groups in shuffled:
        for key, vals in groups.items():
            k2, v2 = reduce_fn(key, vals)
            result[k2] = v2
    if verbose:
        print(f"{len(blocks)} blocks on {n_nodes} nodes · {moved} pairs shuffled · {len(result)} keys reduced on {n_reducers} reducers")
    return result


def check_mapreduce(map_fn, reduce_fn) -> bool:
    """map_fn(doc) -> list of (word, 1); reduce_fn(word, values) -> (word, total)."""
    res = []
    small = ["a b a", "b c", "a"]
    out, err = _safe(lambda: run_mapreduce(map_fn, reduce_fn, small, block_size=1, verbose=False))
    res.append(("'a b a' / 'b c' / 'a' → a:3, b:2, c:1", err is None and out == {"a": 3, "b": 2, "c": 1}, err or f"got {out}"))
    rng = np.random.default_rng(1)
    vocab = ["datos", "nodo", "clúster", "spark", "hadoop", "bloque", "réplica", "clave", "valor"]
    docs = [" ".join(rng.choice(vocab, size=int(rng.integers(3, 12)))) for _ in range(500)]
    out, err = _safe(lambda: run_mapreduce(map_fn, reduce_fn, docs, verbose=False))
    exp = dict(Counter(w for d in docs for w in d.split()))
    res.append(("500 documents on 4 nodes, 3 reducers = sequential count", err is None and out == exp, err or "counts differ from collections.Counter"))
    if err is None:
        pairs, err2 = _safe(map_fn, "x y x")
        ok = err2 is None and sorted(pairs) == [("x", 1), ("x", 1), ("y", 1)]
        res.append(("map emits one (word, 1) per occurrence — no local counting", ok, err2 or f"map('x y x') returned {pairs}"))
    return _report("code-mapreduce", res)


def check_mapreduce_max(map_fn, reduce_fn) -> bool:
    """Records are 'city,temperature'. map_fn(record) -> [(city, temp)]; reduce_fn(city, temps) -> (city, max)."""
    rng = np.random.default_rng(4)
    cities = ["San José", "Madrid", "Lima", "Bogotá"]
    recs = [f"{rng.choice(cities)},{rng.normal(22, 6):.1f}" for _ in range(400)]
    exp = {}
    for r in recs:
        c, t = r.split(",")
        exp[c] = max(exp.get(c, -1e9), float(t))
    out, err = _safe(lambda: run_mapreduce(map_fn, reduce_fn, recs, verbose=False))
    ok = err is None and set(out) == set(exp) and all(np.isclose(float(out[c]), exp[c]) for c in exp)
    return _report("code-mapreduce-max", [("max temperature per city over 400 records", ok, err or f"got {out}")])


def check_replication(place_blocks) -> bool:
    """place_blocks(n_blocks, n_nodes, r) -> {block: [r distinct nodes]}; data must survive any r−1 node failures."""
    from itertools import combinations

    res = []
    for nb, nn, r in [(8, 4, 2), (10, 5, 3), (7, 3, 2), (12, 6, 3)]:
        out, err = _safe(place_blocks, nb, nn, r)
        name = f"{nb} blocks, {nn} nodes, r={r}"
        if err:
            res.append((name, False, err))
            continue
        probs = []
        if sorted(out) != list(range(nb)):
            probs.append("every block 0..n_blocks−1 needs a placement")
        for b, nodes in out.items():
            if len(set(nodes)) != r or len(nodes) != r or not all(0 <= n < nn for n in nodes):
                probs.append(f"block {b} debe estar en {r} distinct valid nodes, got {nodes}")
                break
        if not probs:
            for failed in combinations(range(nn), r - 1):
                lost = [b for b, nodes in out.items() if set(nodes) <= set(failed)]
                if lost:
                    probs.append(f"if nodes {failed} fail, blocks {lost} are lost")
                    break
        load = Counter(n for nodes in out.values() for n in nodes) if not probs else None
        detail = "; ".join(probs) if probs else ""
        res.append((name + (f" · copies per node {dict(sorted(load.items()))}" if load else ""), not probs, detail))
    return _report("code-replication", res)


# ---- 11 · fairness (outside the compendium)
def check_selection_rates(selection_rates) -> bool:
    """selection_rates(y_pred, group) -> {grupo: proporción de filas con y_pred == 1}."""
    y = np.array([1, 0, 1, 1, 0, 0, 1, 0])
    g = np.array(["A", "A", "A", "A", "B", "B", "B", "B"])
    res = []
    got, err = _safe(selection_rates, y, g)
    ok = err is None and set(got) == {"A", "B"} and np.isclose(got["A"], 0.75) and np.isclose(got["B"], 0.25)
    res.append(("A: 3/4 selected, B: 1/4", ok, err or f"got {got}"))
    rng = np.random.default_rng(9)
    yr, gr = rng.integers(0, 2, 300), rng.choice(["x", "y", "z"], 300)
    got, err = _safe(selection_rates, yr, gr)
    ok = err is None and all(np.isclose(got[k], yr[gr == k].mean()) for k in "xyz")
    res.append(("300 random rows, 3 groups", ok, err or f"got {got}"))
    return _report("code-fairness", res)


# ------------------------------------------------------------- solutions
SOLUTIONS = {
    "code-knn": '''def knn_predict(X_train, y_train, x, k):
    d = np.linalg.norm(X_train - x, axis=1)          # distancia a cada punto de entrenamiento
    nearest = np.argsort(d)[:k]                      # índices de los k más cercanos
    labels, counts = np.unique(y_train[nearest], return_counts=True)
    return labels[np.argmax(counts)]                 # voto mayoritario''',
    "code-kfold": '''def kfold_indices(n, k):
    idx = np.arange(n)
    folds = np.array_split(idx, k)                   # k trozos cuyos tamaños difieren como máximo en 1
    return [(np.setdiff1d(idx, va), va) for va in folds]''',
    "code-kmeans": '''def kmeans_step(X, centroids):
    d = ((X[:, None, :] - centroids[None, :, :]) ** 2).sum(-1)   # distancias cuadráticas n × k
    labels = d.argmin(1)                                          # paso de asignación
    new = centroids.astype(float).copy()
    for j in range(len(centroids)):                               # paso de actualización
        if (labels == j).any():
            new[j] = X[labels == j].mean(0)
    return labels, new''',
    "code-pca": '''def pca(X, n_components):
    Xc = X - X.mean(0)                               # center
    C = np.cov(Xc, rowvar=False)                     # covariance matrix
    vals, vecs = np.linalg.eigh(C)                   # eigh: symmetric matrix, ascending order
    order = np.argsort(vals)[::-1]                   # largest eigenvalue first
    vals, vecs = vals[order], vecs[:, order]
    W = vecs[:, :n_components]
    return Xc @ W, vals[:n_components] / vals.sum()''',
    "code-qlearning": '''def q_update(Q, s, a, r, s_next, alpha, gamma, done):
    target = r if done else r + gamma * Q[s_next].max()
    Q[s, a] += alpha * (target - Q[s, a])
    return Q''',
    "code-neuron": '''def neuron(x, w, b, activation):
    z = np.dot(w, x) + b
    return max(0.0, z) if activation == "relu" else 1 / (1 + np.exp(-z))''',
    "code-conv2d": '''def conv2d(image, kernel):
    kh, kw = kernel.shape
    H, W = image.shape
    out = np.zeros((H - kh + 1, W - kw + 1))
    for i in range(out.shape[0]):
        for j in range(out.shape[1]):
            out[i, j] = (image[i:i + kh, j:j + kw] * kernel).sum()
    return out''',
    "code-tokenize": '''def tokenize(text):
    return re.findall(r"\\w+", text.lower())          # \\w matches accented letters and digits''',
    "code-stem": '''def stem(word):
    for suf in sorted(SUFFIXES, key=len, reverse=True):
        if word.endswith(suf) and len(word) - len(suf) >= 3:
            return word[: -len(suf)]
    return word''',
    "code-sentiment": '''def polarity(tokens, lexicon):
    score = sum(lexicon.get(t, 0) for t in tokens)
    return "positiva" if score > 0 else "negativa" if score < 0 else "neutra"''',
    "code-iou": '''def iou(a, b):
    ix = max(0, min(a[2], b[2]) - max(a[0], b[0]))   # anchura del solapamiento (0 si no hay)
    iy = max(0, min(a[3], b[3]) - max(a[1], b[1]))   # altura del solapamiento
    inter = ix * iy
    union = (a[2]-a[0])*(a[3]-a[1]) + (b[2]-b[0])*(b[3]-b[1]) - inter
    return inter / union''',
    "code-mapreduce": '''def wc_map(doc):
    return [(w, 1) for w in doc.split()]

def wc_reduce(word, values):
    return word, sum(values)''',
    "code-mapreduce-max": '''def temp_map(record):
    city, t = record.split(",")
    return [(city, float(t))]

def temp_reduce(city, temps):
    return city, max(temps)''',
    "code-replication": '''def place_blocks(n_blocks, n_nodes, r):
    # turno rotatorio: el bloque b en los nodos b, b+1, ..., b+r-1 (mód n_nodes)
    return {b: [(b + i) % n_nodes for i in range(r)] for b in range(n_blocks)}''',
    "code-fairness": '''def selection_rates(y_pred, group):
    return {g: float(np.mean(y_pred[group == g])) for g in np.unique(group)}''',
}


def show_solution(cid: str) -> None:
    """Muestra una solución de referencia. Si aún no habías superado el ejercicio, cuenta como fallo."""
    if not _P.get(cid, {}).get("last"):
        _record(cid, False)
    print(SOLUTIONS[cid])


print(f"bds_quiz ready · {len(BANK)} questions, {len(CODE)} coding exercises · "
      f"{'interactive widgets' if HAS_WIDGETS else 'TEXT MODE (pip install ipywidgets for widgets)'} · progress file: {PROGRESS_FILE.name}")
