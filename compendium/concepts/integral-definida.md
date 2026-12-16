---
aliases: [definite integral]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [integral-indefinida]
links: [teorema-fundamental-del-calculo, integracion-numerica, suma-de-riemann, area-bajo-la-curva]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Integral definida

> Número que mide el área neta bajo una curva entre dos límites.

> [!abstract] Definición
> La integral definida de f entre a y b es un número: el área neta entre la curva y el eje x en el intervalo [a, b], positiva por encima del eje y negativa por debajo.[^1][^2][^4]

## Intuición

Si la derivada es el velocímetro, la integral es el cuentakilómetros: acumula la velocidad para dar el camino recorrido.[^2]

## Formalización

∫ₐᵇ f(x) dx = F(b) − F(a), con F una antiderivada de f; por ejemplo, ∫₀^π (sin x + 1) dx = 2 + π.[^2][^3]

## Notación

- a y b son los límites de integración.[^1]

## Casos de uso

SymPy calcula la integral definida con sp.integrate(f, (x, a, b)).[^1][^3]

## Ejemplos

- [[examples/derivadas_integrales_y_teorema_fundamental_con_sympy/derivadas_integrales_y_teorema_fundamental_con_sympy]]: secantes que convergen a la tangente, derivadas e integrales simbólicas con SymPy, regla de la cadena comprobada a mano y área acumulada igual a la primitiva

## Relacionados

- [[concepts/integral-indefinida]]
- [[concepts/teorema-fundamental-del-calculo]]
- [[concepts/integracion-numerica]]
- [[concepts/suma-de-riemann]]
- [[concepts/area-bajo-la-curva]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=4]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 22.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 23.
[^4]: Referencia oficial: Ron Larson, Robert P. Hostetler, Bruce H. Edwards. Cálculo, 8.ª ed. McGraw-Hill, 2006.
