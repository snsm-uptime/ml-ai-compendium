---
aliases: [linear transformation]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [espacio-vectorial, matriz]
links: [matriz-de-rotacion, multiplicacion-de-matrices, base, red-neuronal-artificial]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Transformación lineal

> Aplicación que respeta sumas y productos por escalares y se representa con una matriz.

> [!abstract] Definición
> Dados dos espacios vectoriales $V$ y $W$, una aplicación $T: V \to W$ es lineal (u homomorfismo) si preserva la suma de vectores y el producto por escalares.[^1][^2]

## Intuición

Aplicada a una cuadrícula del plano, una matriz la escala, la estira, la rota o la cizalla, y las rectas paralelas siguen siendo paralelas.[^3][^4]

## Formalización

Aditividad: $T(u+v) = T(u) + T(v)$; homogeneidad: $T(cu) = c\,T(u)$.[^1][^2]

Toda transformación lineal se representa por una matriz $A$ con $y = Ax$, donde cada columna de $A$ contiene las componentes de la imagen de un vector de la base de $V$ en la base de $W$.[^1][^5]

## Notación

- El núcleo $Nul(T)$ es el conjunto de vectores de $V$ que van al cero de $W$; la imagen $Im(T)$ es el conjunto de vectores de $W$ que son imagen de algún vector de $V$; $T^{-1}$ existe si y solo si $T$ es biyectiva.[^1]

## Casos de uso

En IA se usan para reducir la dimensionalidad, transformar características y en las capas de las redes neuronales, que aplican una transformación lineal seguida de una activación no lineal.[^6][^7]

## Ejemplos

- [[examples/matrices_como_transformaciones_de_imagenes/matrices_como_transformaciones_de_imagenes]]: imagen como matrices por canal, escala de grises por producto escalar y rotación y escalado de puntos, cuadrículas e imágenes

## Relacionados

- [[concepts/matriz-de-rotacion]]
- [[concepts/multiplicacion-de-matrices]]
- [[concepts/base]]
- [[concepts/red-neuronal-artificial]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=14]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 67.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 43.
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 44.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 68.
[^6]: [[sources/algebra-lineal/assets/apuntes.pdf#page=15]]
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 69.
