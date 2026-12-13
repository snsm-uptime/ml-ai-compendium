---
aliases: [objective function]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [optimizacion]
links: [funcion-de-coste, error-cuadratico-medio, entropia-cruzada, aprendizaje-por-refuerzo, restriccion]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Función objetivo

> Función que un problema de optimización maximiza o minimiza.

> [!abstract] Definición
> La función objetivo expresa el objetivo principal de un problema de optimización, que consiste en maximizarla o minimizarla en función de las variables del problema.[^1][^2]

## Intuición

Por convención los problemas se plantean como minimización: maximizar f equivale a minimizar −f. En aprendizaje automático la función objetivo suele llamarse función de coste o de pérdida.[^3]

## Formalización

Para una regresión lineal ŷ = wx + b ajustada por mínimos cuadrados, L(w, b) = (1/N) Σᵢ (yᵢ − wxᵢ − b)², un cuenco convexo en el plano (w, b).[^4][^5]

## Notación

- En aprendizaje automático suele llamarse función de pérdida (loss) o función de coste.[^2]

## Casos de uso

Ejemplos: el error cuadrático medio en regresión, la entropía cruzada en clasificación y la recompensa esperada en aprendizaje por refuerzo, que se maximiza o, equivalentemente, se minimiza su negativo.[^2]

Fuera del ML: maximizar ganancias o eficiencia, minimizar costos o la distancia de viaje.[^1]

## Ejemplos

- [[examples/descenso_de_gradiente_tasa_de_aprendizaje/descenso_de_gradiente_tasa_de_aprendizaje]]: descenso de gradiente genérico con criterio de parada: tasas lenta, adecuada y divergente, trayectoria sobre curvas de nivel y mínimo local que depende del punto de partida
- [[examples/optimizacion_con_restriccion_region_factible/optimizacion_con_restriccion_region_factible]]: mínimo libre frente a mínimo sujeto a x + y ≤ 1: región factible sombreada y óptimo en su frontera, hallado por muestreo, con SLSQP y por proyección
- [[examples/descenso_de_gradiente_por_lotes_estocastico_y_minilotes/descenso_de_gradiente_por_lotes_estocastico_y_minilotes]]: regresión lineal por mínimos cuadrados ajustada con descenso por lotes, estocástico y por minilotes: trayectorias sobre las curvas de nivel del MSE, pérdida por época y ruido final

## Relacionados

- [[concepts/optimizacion]]
- [[concepts/funcion-de-coste]]
- [[concepts/error-cuadratico-medio]]
- [[concepts/entropia-cruzada]]
- [[concepts/aprendizaje-por-refuerzo]]
- [[concepts/restriccion]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=9]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 54.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wolfram MathWorld, «Objective Function», https://mathworld.wolfram.com/ObjectiveFunction.html
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 55.
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 57.
