---
aliases: [cross product]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [vector]
links: [producto-escalar, norma]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Producto vectorial

> Vector perpendicular a dos vectores de $\mathbb{R}^3$.

> [!abstract] Definición
> El producto vectorial es una operación entre dos vectores de $\mathbb{R}^3$ que produce un tercer vector perpendicular al plano definido por los dos originales.[^1][^2]

## Intuición

La magnitud del vector resultante está relacionada con el área del paralelogramo definido por los dos vectores, y el producto no es conmutativo.[^1]

## Formalización

$v \times w = [v_2 w_3 - v_3 w_2,\; v_3 w_1 - v_1 w_3,\; v_1 w_2 - v_2 w_1]$.[^1][^2]

## Notación

- Se denota $v \times w$; en NumPy, `np.cross(a, b)`.[^1][^3]

## Casos de uso

En mecánica el producto vectorial se usa para calcular el torque y el momento angular.[^4]

## Ejemplos

- [[examples/operaciones_con_vectores_y_producto_escalar/operaciones_con_vectores_y_producto_escalar]]: suma, norma, productos escalar y vectorial, regla del paralelogramo y coseno entre vectores alineados, perpendiculares y opuestos

## Relacionados

- [[concepts/producto-escalar]]
- [[concepts/norma]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=4]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 11.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 12.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Cross product», https://en.wikipedia.org/wiki/Cross_product
