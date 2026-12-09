<!-- PROTOTYPE (validated 2026-12-08): plan approval through question dialogs. Each table is one AskUserQuestion round the owner sees. -->

**Chat, before the dialogs** (summary only, no decisions asked here):

> Plan de compilación · 2026-12-08T18:40-06:00
> aprendizaje-supervisado: 2 términos nuevos, 2 Conceptos nuevos, 1 fusión, 1 afirmación sin fuente.
> optimizacion: 1 término en empate, 1 choque.
> Sugiero 2 referencias oficiales. Omití 1 elemento rechazado antes (ver `rejected.md`). Te pregunto por secciones.

Rules:
- Rounds follow the plan's sections in order: Glosarios → Conceptos → Referencias oficiales → Afirmaciones sin fuente.
- Every item is shown: multiSelect, 4 items per question, 4 questions per round, as many rounds as needed. No bulk "approve all".
- Owner ties and clashes are single-select questions, with the proposed answer first and marked (Recomendado). "Other" lets the owner type another name or owner.
- A rejected term also drops its Concept; the Conceptos round only lists Concepts whose terms survived.
- Rejected items go to `compendium/sources/<course>/rejected.md` (committed), with the Source Material and its last-change time. The next run does not propose them again unless that file changes.
- Nothing is written until the last round is answered.

**Round 1: Glosarios**

| header | question | options |
|---|---|---|
| Nuevos 1/1 | ¿Qué términos nuevos de aprendizaje-supervisado apruebas? (multiSelect) | Árbol de decisión · Entropía cruzada |
| Dueño | "Descenso de gradiente" lo introducen dos cursos. ¿Quién es dueño? | aprendizaje-supervisado (Recomendado, fuente del 2026-11-02) · optimizacion (2026-11-20) |
| Momento | "Momento" (optimizador) choca con el momento estadístico. ¿Nombre canónico? | Momento (optimización) (Recomendado) · Momentum · Rechazar el término |

**Round 2: Conceptos**

| header | question | options |
|---|---|---|
| Crear 1/1 | ¿Qué Conceptos nuevos creo? (multiSelect) | decision-tree · cross-entropy · gradient-descent |
| Fusionar 1/1 | ¿Qué fusiones apruebas? (multiSelect) | regularization: L1 desde semana-05.pdf p.20 |

**Round 3: Referencias y afirmaciones sin fuente**

| header | question | options |
|---|---|---|
| Referencias | ¿Qué referencias sugeridas pasan a ser oficiales? (multiSelect) | Goodfellow, Deep Learning cap. 8 · scikit-learn DecisionTreeClassifier |
| Sin fuente | bias-variance: "sesgo² + varianza + ruido" perdió su fuente. ¿Qué hago? | Mantener tachada (Recomendado) · Respaldar con referencia oficial · Quitar la afirmación |

With 12 new terms, "Nuevos" becomes "Nuevos 1/3", "2/3", "3/3" (4 terms each), spilling into another round when a round already has 4 questions.

`rejected.md` sketch:

```md
# Rechazados: aprendizaje-supervisado

- 2026-12-08T18:52-06:00 · término **Momento** · fuente `lectura-02.pdf` (último cambio 2026-11-20T09:14-06:00)
```
