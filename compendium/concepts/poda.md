---
aliases: [pruning]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [arbol-de-decision]
links: [poda-por-coste-complejidad, sobreajuste, exactitud]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Poda

> Control del tamaño de un árbol de decisión, antes o después de entrenarlo.

> [!abstract] Definición
> La poda controla el tamaño de un árbol de decisión, a priori limitando su crecimiento (por ejemplo con `max_depth`) o a posteriori recortando nodos del árbol entrenado, como la poda por coste-complejidad.[^1] Limitar `max_depth` es poda a priori (pre-pruning) y la poda por coste-complejidad recorta a posteriori (post-pruning) nodos del árbol ya entrenado.[^1]

## Intuición

Al aumentar $\alpha$ la accuracy de entrenamiento baja, pero la de test suele mejorar hasta un $\alpha$ óptimo antes de caer, síntoma de que la poda reduce el sobreajuste.[^3]

## Formalización

La poda por coste-complejidad minimiza $R_\alpha(T) = R(T) + \alpha\,|T|$, donde $R(T)$ es el error del árbol y $|T|$ su número de hojas; cuanto mayor $\alpha$, más pequeño queda el árbol.[^1]

## Notación

- En sklearn, `ccp_alpha` fija $\alpha$ y `cost_complexity_pruning_path` devuelve los valores de $\alpha$ candidatos.[^2]

## Casos de uso

Se elige el árbol con mayor accuracy de test a lo largo del camino de poda, mucho más pequeño y fácil de interpretar.[^3]

## Ejemplos

- [[examples/poda_coste_complejidad/poda_coste_complejidad]]: elige max_depth con validación cruzada y recorre el camino de poda por coste-complejidad, graficando accuracy y número de hojas frente a α

## Relacionados

- [[concepts/arbol-de-decision]]
- [[concepts/poda-por-coste-complejidad]]
- [[concepts/sobreajuste]]
- [[concepts/exactitud]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 29.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 31.
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 32.
