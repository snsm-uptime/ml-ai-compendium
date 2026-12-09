---
aliases: [Gradient descent]
courses: [aprendizaje-supervisado, optimizacion]
tags: [optimizacion, deleted-source]
dependencies: ["[[concepts/derivative]]", "[[concepts/loss-function]]"]
links: ["[[concepts/stochastic-gradient-descent]]", "[[examples/gradient-descent-linear-regression.ipynb]]", "[[sources/aprendizaje-supervisado/GLOSSARY]]"]
created: 2026-12-08T16:36-06:00
updated: 2026-12-15T09:10-06:00
---

# Descenso de gradiente

## Definición
Método iterativo que minimiza una función moviendo los parámetros en la dirección opuesta a su gradiente.[^1]

## Intuición
Bajar una montaña con niebla: en cada paso se mira solo la pendiente bajo los pies.[^2]

## Formalización
$$\theta_{t+1} = \theta_t - \eta \, \nabla_\theta J(\theta_t)$$
La tasa de aprendizaje $\eta$ controla el tamaño del paso.[^1]

## Notación
$\theta$ parámetros, $J$ [[concepts/loss-function|función de pérdida]], $\eta$ tasa de aprendizaje.

## Casos de uso
- Entrenar una regresión lineal con millones de filas, donde la solución cerrada es costosa.[^3]

## Ejemplos
- [[examples/gradient-descent-linear-regression.ipynb]]

## Relacionados
- Depende de: [[concepts/derivative|Derivada]], [[concepts/loss-function|Función de pérdida]]
- Ver también: [[concepts/stochastic-gradient-descent|Descenso de gradiente estocástico]]

[^1]: [[sources/aprendizaje-supervisado/semana-03.pdf#page=12]], actualizado 2026-12-15 según Source History.
[^2]: [[sources/optimizacion/clase-02.pptx]], diapositiva 7. #deleted
[^3]: ⚠️ Fuente externa (no provista por el dueño): Goodfellow et al., *Deep Learning*, §4.3.
