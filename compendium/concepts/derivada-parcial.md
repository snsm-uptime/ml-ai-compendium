---
aliases: [partial derivative]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada]
links: [gradiente, matriz-hessiana]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Derivada parcial

> Derivada de una función de varias variables respecto a una sola, con las demás fijas.

> [!abstract] Definición
> La derivada parcial indica cómo cambia una función de varias variables cuando solo varía una de ellas y el resto se mantiene constante.[^1][^2]

## Intuición

Una derivada parcial mide cómo cambia la función al moverse solo a lo largo de un eje coordenado, tratando las demás variables como constantes.[^3]

## Formalización

Para f(x, y) = x² + 2xy + y², ∂f/∂x = 2x + 2y tratando y como constante, y ∂f/∂y = 2x + 2y.[^1]

## Notación

- Se denota ∂f/∂x (respecto a x) o ∂f/∂xᵢ (respecto a la i-ésima variable).[^1][^2]

## Casos de uso

Las derivadas parciales aparecen en las ecuaciones en derivadas parciales y son las componentes del gradiente que usan los algoritmos de optimización.[^3]

## Ejemplos

## Relacionados

- [[concepts/derivada]]
- [[concepts/gradiente]]
- [[concepts/matriz-hessiana]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 49.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Partial derivative», https://en.wikipedia.org/wiki/Partial_derivative
