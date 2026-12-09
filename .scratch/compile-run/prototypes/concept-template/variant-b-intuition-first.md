---
aliases: [Gradient descent]
courses: [aprendizaje-supervisado, optimizacion]
tags: [optimizacion, deleted-source]
dependencies: ["[[concepts/derivative]]", "[[concepts/loss-function]]"]
links: ["[[concepts/stochastic-gradient-descent]]", "[[examples/gradient-descent-linear-regression.ipynb]]", "[[sources/aprendizaje-supervisado/GLOSSARY]]"]
created: 2026-12-08T16:36-06:00
updated: 2026-12-15T09:10-06:00
---

# Descenso de gradiente

> Minimiza una función dando pasos en contra de su gradiente.

## Intuición
Bajar una montaña con niebla: en cada paso se mira solo la pendiente bajo los pies.[^2]

## Definición formal
$$\theta_{t+1} = \theta_t - \eta \, \nabla_\theta J(\theta_t)$$[^1]

### Notación por Curso
| Símbolo | aprendizaje-supervisado | optimizacion |
|---|---|---|
| parámetros | $\theta$ | $x$ |
| tasa de aprendizaje | $\eta$ | $\alpha$ |

## Casos de uso
- Entrenar una regresión lineal con millones de filas.

  > [!warning] Fuente externa
  > Este caso de uso proviene de una fuente no provista por el dueño.[^3]

## Ejemplos
- [[examples/gradient-descent-linear-regression.ipynb]]

## Historial
- 2026-12-15: Definición formal actualizada (cambió `semana-03.pdf`).
- 2026-12-15: `clase-02.pptx` eliminada; la intuición queda sin fuente vigente.

[^1]: [[sources/aprendizaje-supervisado/semana-03.pdf#page=12]]
[^2]: ~~[[sources/optimizacion/clase-02.pptx]]~~ (eliminada) #deleted
[^3]: Goodfellow et al., *Deep Learning*, §4.3.
