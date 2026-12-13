---
aliases: [batch gradient descent]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [descenso-de-gradiente-estocastico, descenso-de-gradiente-por-minilotes]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Descenso de gradiente por lotes

> Descenso de gradiente con el gradiente exacto de todo el dataset en cada paso.

> [!abstract] Definición
> El descenso de gradiente por lotes (BGD) usa los N ejemplos del dataset para calcular el gradiente exacto en cada actualización.[^1]

## Intuición

Cada paso es el correcto y la trayectoria es suave y directa, pero hay que procesar el dataset entero antes de avanzar, lo que lo hace inviable con datasets grandes.[^1][^2]

## Formalización

## Notación

## Casos de uso

Al necesitar todo el conjunto de datos en cada paso, el descenso por lotes es estable pero lento en conjuntos muy grandes y no admite actualizaciones en línea.[^3]

## Ejemplos

- [[examples/descenso_de_gradiente_por_lotes_estocastico_y_minilotes/descenso_de_gradiente_por_lotes_estocastico_y_minilotes]]: regresión lineal por mínimos cuadrados ajustada con descenso por lotes, estocástico y por minilotes: trayectorias sobre las curvas de nivel del MSE, pérdida por época y ruido final

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/descenso-de-gradiente-estocastico]]
- [[concepts/descenso-de-gradiente-por-minilotes]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 76.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 79.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Sebastian Ruder, «An overview of gradient descent optimization algorithms», arXiv:1609.04747, https://arxiv.org/abs/1609.04747
