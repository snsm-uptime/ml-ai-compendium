---
aliases: [Poisson distribution]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [distribucion-de-probabilidad]
links: [distribucion-binomial, distribucion-exponencial]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Distribución de Poisson

> Número de eventos raros en un intervalo fijo con tasa media λ.

> [!abstract] Definición
> La distribución de Poisson es una distribución discreta que modela el número de eventos raros que ocurren en un intervalo fijo de tiempo o espacio cuando se conoce su tasa media λ.[^1][^2][^6]

## Intuición

Surge como límite de una binomial con n → ∞ y p → 0 manteniendo λ = np constante, de ahí que modele eventos raros.[^2][^3]

Supone que la ocurrencia de un evento no afecta a la de otros en el mismo intervalo y que los eventos ocurren a una tasa constante y baja.[^4]

## Formalización

P(X = k) = λᵏe^(−λ)/k!, con k = 0, 1, 2, …; E[X] = Var[X] = λ.[^1][^2]

## Notación

- Tiene un único parámetro λ, que es a la vez su media y su varianza.[^5]

## Casos de uso

Modela llamadas a un centro de atención al cliente, errores de tipeo por página, llegadas de correos o accidentes en una intersección.[^1][^4][^2]

## Ejemplos

- [[examples/distribuciones_discretas_y_continuas/distribuciones_discretas_y_continuas]]: muestras de seis distribuciones frente a su PMF o PDF, sus medias y varianzas, y binomial ≈ Poisson
- [[examples/exponencial_falta_de_memoria/exponencial_falta_de_memoria]]: tiempos entre llegadas de un proceso de Poisson y la falta de memoria de la exponencial

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/distribucion-binomial]]
- [[concepts/distribucion-exponencial]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=11]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 57.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 50.
[^4]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=12]]
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Poisson distribution», https://en.wikipedia.org/wiki/Poisson_distribution
[^6]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
