---
aliases: [fundamental theorem of calculus]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada, integral-indefinida, integral-definida]
links: []
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Teorema fundamental del cálculo

> Teorema que conecta la derivación con la integración.

> [!abstract] Definición
> El teorema fundamental del cálculo, desarrollado por Newton y Leibniz en el siglo XVII, establece la conexión entre la derivación y la integración de funciones.[^1]

## Intuición

El área bajo f desde a hasta b, vista como función de b, se va acumulando y dibuja la curva de la antiderivada F.[^2][^3]

## Formalización

Primera parte: si f es continua en [a, b] y F es una antiderivada suya, ∫ₐᵇ f(x) dx = F(b) − F(a) (regla de Barrow).[^1][^3][^4]

Segunda parte: d/dx ∫ₐˣ f(t) dt = f(x), es decir, la derivada de la integral respecto a su límite superior es la función evaluada en ese límite.[^1]

## Notación

## Casos de uso

La segunda parte del teorema (regla de Barrow o teorema de evaluación) permite calcular integrales definidas exactas con una antiderivada en lugar de con límites de sumas.[^5]

## Ejemplos

- [[examples/derivadas_integrales_y_teorema_fundamental_con_sympy/derivadas_integrales_y_teorema_fundamental_con_sympy]]: secantes que convergen a la tangente, derivadas e integrales simbólicas con SymPy, regla de la cadena comprobada a mano y área acumulada igual a la primitiva

## Relacionados

- [[concepts/derivada]]
- [[concepts/integral-indefinida]]
- [[concepts/integral-definida]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=5]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 24.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 25.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Fundamental theorem of calculus», https://en.wikipedia.org/wiki/Fundamental_theorem_of_calculus
