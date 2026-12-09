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

> [!abstract] Definición
> Método iterativo que minimiza una función moviendo los parámetros en la dirección opuesta a su gradiente.[^1]

> [!caution]- Fuente eliminada
> `sources/optimizacion/clase-02.pptx` se eliminó el 2026-12-15. Lo que cita [^2] queda sin fuente vigente.

## Intuición
Bajar una montaña con niebla.[^2]

## Formalización
$$\theta_{t+1} = \theta_t - \eta \, \nabla_\theta J(\theta_t)$$
*(Actualizado 2026-12-15: cambió `semana-03.pdf`.)*[^1]

## Casos de uso
> [!warning] Fuente externa
> - Entrenar una regresión lineal con millones de filas.[^3]

## Ejemplos
- [[examples/gradient-descent-linear-regression.ipynb]]

[^1]: [[sources/aprendizaje-supervisado/semana-03.pdf#page=12]]
[^2]: [[sources/optimizacion/clase-02.pptx]] #deleted
[^3]: Goodfellow et al., *Deep Learning*, §4.3.
