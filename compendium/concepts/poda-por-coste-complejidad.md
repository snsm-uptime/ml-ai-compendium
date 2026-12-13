---
aliases: [cost-complexity pruning]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [arbol-de-decision, poda]
links: [poda, arbol-de-decision, sobreajuste, infraajuste, validacion-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Poda por coste-complejidad

> Poda a posteriori que recorta un árbol entrenado minimizando su error más $\alpha$ veces su número de hojas.

> [!abstract] Definición
> La poda por coste-complejidad recorta un árbol ya entrenado penalizando su número de hojas; la poda a priori, en cambio, limita su crecimiento con `max_depth`.[^1]

## Intuición

Cuanto mayor es $\alpha$, más se castiga la complejidad y más pequeño queda el árbol.[^1]

## Formalización

$R_\alpha(T) = R(T) + \alpha\,|T|$, donde $R(T)$ es el error del árbol, $|T|$ su número de hojas y $\alpha$ el parámetro de complejidad (`ccp_alpha`).[^1]

## Notación

- $T$: árbol; $R(T)$: su error; $|T|$: número de hojas; $\alpha$: `ccp_alpha` en scikit-learn.[^1]

## Casos de uso

Se elige la profundidad o $\alpha$ más pequeños a partir de los cuales la métrica de validación deja de mejorar; demasiado restrictivos llevan al infraajuste.[^1]

## Ejemplos

- [[examples/poda_coste_complejidad/poda_coste_complejidad]]: elige max_depth con validación cruzada y recorre el camino de poda por coste-complejidad, graficando accuracy y número de hojas frente a α

## Relacionados

- [[concepts/arbol-de-decision]]
- [[concepts/infraajuste]]
- [[concepts/poda]]
- [[concepts/sobreajuste]]
- [[concepts/validacion-cruzada]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Poda]]
