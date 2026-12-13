---
aliases: [mini-batch gradient descent]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [descenso-de-gradiente-por-lotes, descenso-de-gradiente-estocastico]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Descenso de gradiente por minilotes

> Descenso de gradiente con el gradiente de un subconjunto pequeño de ejemplos en cada paso.

> [!abstract] Definición
> El descenso de gradiente por minilotes calcula cada actualización con un subconjunto de m ejemplos, con 1 ≪ m ≪ N.[^1]

## Intuición

Es el compromiso entre BGD y SGD: reduce el ruido respecto a SGD y su coste por paso es muy inferior al de BGD.[^1][^2]

## Formalización

Una época es una pasada completa por todos los minilotes; el tamaño de minilote (típicamente 64, 128 o 256) es un hiperparámetro adicional.[^3]

## Notación

## Casos de uso

Los tamaños típicos están entre 32 y 512; vectoriza bien en GPU y es la variante con que se entrena casi todo en aprendizaje profundo.[^1][^2]

## Ejemplos

- [[examples/descenso_de_gradiente_por_lotes_estocastico_y_minilotes/descenso_de_gradiente_por_lotes_estocastico_y_minilotes]]: regresión lineal por mínimos cuadrados ajustada con descenso por lotes, estocástico y por minilotes: trayectorias sobre las curvas de nivel del MSE, pérdida por época y ruido final

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/descenso-de-gradiente-por-lotes]]
- [[concepts/descenso-de-gradiente-estocastico]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 76.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 79.
[^3]: ⚠️ Fuente externa (no provista por el dueño): A. Zhang, Z. C. Lipton, M. Li y A. J. Smola, Dive into Deep Learning, «Minibatch Stochastic Gradient Descent», https://d2l.ai/chapter_optimization/minibatch-sgd.html
