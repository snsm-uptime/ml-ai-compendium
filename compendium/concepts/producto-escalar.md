---
aliases: [dot product]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [vector]
links: [norma, similitud-del-coseno, producto-vectorial, multiplicacion-de-matrices]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Producto escalar

> Número que resume cuánto se alinean dos vectores.

> [!abstract] Definición
> El producto escalar (producto punto o producto interno) es una operación entre dos vectores de igual dimensión que produce un número real.[^1][^2]

## Intuición

Cuantifica el alineamiento entre dos vectores: vale 0 si son perpendiculares, es máximo si comparten dirección y es negativo si apuntan en sentidos opuestos.[^1][^3]

## Formalización

$v \cdot w = v_1 w_1 + v_2 w_2 + \dots + v_n w_n$, que también se expresa como $\lVert v \rVert \, \lVert w \rVert \cos(\theta)$, con $\theta$ el ángulo entre los vectores.[^1][^4][^3]

## Notación

- Se denota $v \cdot w$ o $\langle v, w \rangle$; es conmutativo y distributivo sobre la suma; en NumPy, `np.dot(a, b)`.[^1][^5]

## Casos de uso

Es la base de los mecanismos de atención en transformers, de la similitud del coseno y de muchos métodos de ML basados en representaciones vectoriales.[^6]

La conversión de una imagen RGB a escala de grises es un producto escalar de cada píxel con los pesos $[0.299, 0.587, 0.114]$.[^7][^8]

## Ejemplos

- [[examples/operaciones_con_vectores_y_producto_escalar/operaciones_con_vectores_y_producto_escalar]]: suma, norma, productos escalar y vectorial, regla del paralelogramo y coseno entre vectores alineados, perpendiculares y opuestos
- [[examples/matrices_como_transformaciones_de_imagenes/matrices_como_transformaciones_de_imagenes]]: imagen como matrices por canal, escala de grises por producto escalar y rotación y escalado de puntos, cuadrículas e imágenes

## Relacionados

- [[concepts/norma]]
- [[concepts/similitud-del-coseno]]
- [[concepts/producto-vectorial]]
- [[concepts/multiplicacion-de-matrices]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=4]]
[^2]: Referencia oficial: Lay, D. C. (2015). Linear Algebra and Its Applications. Pearson.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 17.
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 11.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 12.
[^6]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 19.
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 40.
[^8]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 41.
