---
aliases: [normal distribution]
courses: [probabilidad-estadistica, machine-learning]
tags: [probabilidad]
dependencies: [distribucion-de-probabilidad, valor-esperado, desviacion-estandar]
links: [teorema-central-del-limite, z-score, grafico-q-q]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Distribución normal

> Distribución continua simétrica en forma de campana, de parámetros μ y σ.

> [!abstract] Definición
> La distribución normal o gaussiana es una distribución continua simétrica en forma de campana caracterizada por su media μ y su desviación estándar σ.[^1][^2][^7]

## Intuición

μ indica dónde está el centro de la campana y σ cómo de ancha es.[^1][^2]

Por el teorema central del límite, una cantidad que resulta de sumar muchos efectos pequeños e independientes tiende a ser normal, por eso aparece en alturas, errores de medición o ruido de sensores.[^2][^3]

## Formalización

f(x) = (1/(σ√(2π)))·exp(−(x − μ)²/(2σ²)); E[X] = μ y Var[X] = σ².[^1][^2]

Regla empírica: aproximadamente el 68 %, el 95 % y el 99,7 % de los datos caen a menos de una, dos y tres desviaciones estándar de la media.[^1][^4]

En notación condicional: f(x | μ, σ²) = (1/(σ√(2π)))·exp(−(x − μ)²/(2σ²)).[^8]

## Notación

- Se escribe N(μ, σ); con μ = 0 y σ = 1 es la normal estándar.[^5][^6]

## Casos de uso

Modela alturas de individuos, puntuaciones de examen y errores de medición, y se usa en inferencia estadística, pruebas de hipótesis y análisis de regresión.[^1][^2]

## Ejemplos

- [[examples/distribuciones_discretas_y_continuas/distribuciones_discretas_y_continuas]]: muestras de seis distribuciones frente a su PMF o PDF, sus medias y varianzas, y binomial ≈ Poisson
- [[examples/teorema_central_del_limite_sumas/teorema_central_del_limite_sumas]]: sumas estandarizadas de exponenciales que convergen a la normal y la regla 68-95-99,7
- [[examples/bondad_de_ajuste_alturas/bondad_de_ajuste_alturas]]: pruebas KS, Anderson-Darling y Shapiro-Wilk y gráficos Q-Q sobre alturas

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/valor-esperado]]
- [[concepts/desviacion-estandar]]
- [[concepts/teorema-central-del-limite]]
- [[concepts/z-score]]
- [[concepts/grafico-q-q]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=10]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 51.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 53.
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 56.
[^5]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=11]]
[^6]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 55.
[^7]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
[^8]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
