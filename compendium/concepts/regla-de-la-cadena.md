---
aliases: [chain rule]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada]
links: [regla-del-producto-derivacion, derivada-parcial, red-neuronal-artificial, retropropagacion]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Regla de la cadena

> Regla para derivar una composición de funciones multiplicando las derivadas intermedias.

> [!abstract] Definición
> La regla de la cadena da la derivada de una función compuesta: (f(g(x)))′ = f′(g(x))·g′(x).[^1]

## Intuición

Si y depende de u y u depende de x, la tasa de cambio de y respecto a x es el producto de las dos tasas intermedias: los cambios se encadenan multiplicándose.[^2]

## Formalización

Por ejemplo, la derivada de ln(1 + x²) es 2x/(1 + x²), obtenida con la regla de la cadena.[^3][^4]

## Notación

- En notación de Leibniz la regla se escribe dy/dx = (dy/du)·(du/dx); en varias variables las derivadas se sustituyen por matrices jacobianas y el producto por producto de matrices.[^2]

## Casos de uso

Es la pieza clave del entrenamiento de redes neuronales: el backpropagation aplica la regla de la cadena de forma sistemática a una composición muy extensa de funciones.[^1]

## Ejemplos

- [[examples/derivadas_integrales_y_teorema_fundamental_con_sympy/derivadas_integrales_y_teorema_fundamental_con_sympy]]: secantes que convergen a la tangente, derivadas e integrales simbólicas con SymPy, regla de la cadena comprobada a mano y área acumulada igual a la primitiva

## Relacionados

- [[concepts/derivada]]
- [[concepts/regla-del-producto-derivacion]]
- [[concepts/derivada-parcial]]
- [[concepts/red-neuronal-artificial]]
- [[concepts/retropropagacion]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 17.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Chain rule», https://en.wikipedia.org/wiki/Chain_rule
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 18.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 19.
