---
aliases: [gradient]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada-parcial]
links: [punto-critico, matriz-hessiana, descenso-de-gradiente, pendiente]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Gradiente

> Vector de derivadas parciales que apunta hacia el máximo crecimiento de la función.

> [!abstract] Definición
> El gradiente es el vector formado por todas las derivadas parciales de una función de varias variables.[^1][^2]

## Intuición

Apunta en la dirección de máximo crecimiento de f, su magnitud mide cuán empinada es esa subida y es perpendicular a las curvas de nivel.[^1][^2][^3]

## Formalización

∇f(x) = (∂f/∂x₁, ∂f/∂x₂, …, ∂f/∂xₙ); para f(x, y) = x² + 2xy + y², ∇f = (2x + 2y, 2x + 2y).[^1][^2]

## Notación

- Se denota ∇f o ∇f(x).[^1][^2]

## Casos de uso

Los puntos críticos de una función multivariable son aquellos donde el gradiente se anula, ∇f(x*) = 0, o no existe.[^1][^2]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/derivada-parcial]]
- [[concepts/punto-critico]]
- [[concepts/matriz-hessiana]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/pendiente]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 49.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 50.
