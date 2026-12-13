---
aliases: [derivative]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [pendiente]
links: [regla-de-la-cadena, regla-de-la-suma-derivacion, regla-del-producto-derivacion, integral-indefinida, derivada-parcial, punto-critico, teorema-fundamental-del-calculo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Derivada

> Tasa de cambio instantánea de una función: la pendiente de su recta tangente.

> [!abstract] Definición
> La derivada de f en x₀ es su tasa de cambio instantánea, el límite de la pendiente entre x₀ y x₀ + h cuando h tiende a 0.[^1][^2][^3][^4]

## Intuición

Geométricamente, f′(x₀) es la pendiente de la recta tangente a la curva en x₀: las rectas secantes convergen a ella cuando h → 0.[^2][^5]

Es como el velocímetro de un coche, que da la velocidad instantánea y no la media del viaje.[^2]

La derivada puede verse como una nueva función: donde f′ > 0 la función f crece, donde f′ < 0 decrece, y sus ceros corresponden a los extremos locales de f.[^6][^7]

## Formalización

f′(x₀) = lím_{h→0} (f(x₀ + h) − f(x₀))/h.[^2]

Regla de la potencia: la derivada de xⁿ es n·xⁿ⁻¹; por ejemplo, la derivada de 3x² − 2x + 1 es 6x − 2.[^1][^8]

Reglas básicas: la derivada de una constante es 0, de eˣ es eˣ, de ln x es 1/x, de sin x es cos x y de cos x es −sin x; la de una suma es la suma de derivadas y la de un producto es f′g + fg′.[^8]

## Notación

- Se denota f′(x₀) o df/dx evaluada en x₀.[^1][^2]

## Casos de uso

SymPy calcula derivadas de forma simbólica con sp.diff(f, x), sin aproximaciones numéricas.[^1][^9][^10]

## Ejemplos

- [[examples/derivadas_integrales_y_teorema_fundamental_con_sympy/derivadas_integrales_y_teorema_fundamental_con_sympy]]: secantes que convergen a la tangente, derivadas e integrales simbólicas con SymPy, regla de la cadena comprobada a mano y área acumulada igual a la primitiva

## Relacionados

- [[concepts/pendiente]]
- [[concepts/regla-de-la-cadena]]
- [[concepts/regla-de-la-suma-derivacion]]
- [[concepts/regla-del-producto-derivacion]]
- [[concepts/integral-indefinida]]
- [[concepts/derivada-parcial]]
- [[concepts/punto-critico]]
- [[concepts/teorema-fundamental-del-calculo]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=4]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 13.
[^3]: Referencia oficial: Ron Larson, Robert P. Hostetler, Bruce H. Edwards. Cálculo, 8.ª ed. McGraw-Hill, 2006.
[^4]: Referencia oficial: G. Bradley y K. J. Smith. Cálculo de una variable, vol. 1. Prentice Hall, 1998.
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 14.
[^6]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 15.
[^7]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 16.
[^8]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 17.
[^9]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 20.
[^10]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 21.
