---
aliases: [gradient ascent]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [funcion-objetivo, tasa-de-aprendizaje, gradiente]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Ascenso del gradiente

> Variante del descenso de gradiente que suma el gradiente para maximizar.

> [!abstract] Definición
> Para maximizar se suma el gradiente en la actualización; a esa variante se le llama ascenso del gradiente.[^1]

## Intuición

El ascenso del gradiente se usa para maximizar funciones cóncavas, por ejemplo la log-verosimilitud en la regresión logística, y el máximo alcanzado depende del punto de partida.[^2]

## Formalización

## Notación

## Casos de uso

Maximizar R(p) = −2p² + 60p − 200 equivale a minimizar −R(p), pasando el gradiente negado al descenso; la solución analítica es p = 15 con R(15) = 250.[^3][^4]

## Ejemplos

- [[examples/ascenso_del_gradiente_maximizar_ingresos/ascenso_del_gradiente_maximizar_ingresos]]: maximizar R(p) = −2p² + 60p − 200 sumando el gradiente, equivalente a minimizar −R, con α = 0.5 que oscila y α = 0.01 que avanza lento hacia el óptimo p = 15

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-objetivo]]
- [[concepts/tasa-de-aprendizaje]]
- [[concepts/gradiente]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 63.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Gradient ascent», https://en.wikipedia.com/wiki/Gradient_ascent
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 70.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 71.
