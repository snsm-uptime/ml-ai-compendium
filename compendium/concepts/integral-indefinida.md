---
aliases: [indefinite integral]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada]
links: [integral-definida, teorema-fundamental-del-calculo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Integral indefinida

> Operación inversa de la derivación: la familia de primitivas F(x) + C.

> [!abstract] Definición
> La integral indefinida, o antiderivada, es la operación inversa de la derivación y devuelve una familia de funciones F(x) + C con F′(x) = f(x).[^1][^2][^4]

## Intuición

Se añade una constante arbitraria C porque una derivada no basta para determinar por completo la función original.[^1]

## Formalización

∫ f(x) dx = F(x) + C; por ejemplo, ∫ (2x + 3) dx = x² + 3x + C.[^1]

## Notación

- C es la constante de integración y F(x) la antiderivada (primitiva) de f(x).[^1]

## Casos de uso

SymPy calcula la integral indefinida con sp.integrate(f, x); por ejemplo, ∫ (sin x + 1) dx = x − cos x + C.[^1][^3]

## Ejemplos

- [[examples/derivadas_integrales_y_teorema_fundamental_con_sympy/derivadas_integrales_y_teorema_fundamental_con_sympy]]: secantes que convergen a la tangente, derivadas e integrales simbólicas con SymPy, regla de la cadena comprobada a mano y área acumulada igual a la primitiva

## Relacionados

- [[concepts/derivada]]
- [[concepts/integral-definida]]
- [[concepts/teorema-fundamental-del-calculo]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=4]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 22.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 23.
[^4]: Referencia oficial: G. Bradley y K. J. Smith. Cálculo de una variable, vol. 1. Prentice Hall, 1998.
