---
aliases: [rectified linear unit (ReLU)]
courses: [machine-learning]
tags: [redes-neuronales]
dependencies: []
links: [funcion-sigmoide]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# ReLU

> Función de activación que deja pasar las entradas positivas y anula las negativas.

> [!abstract] Definición
> ReLU es una función de activación definida como la parte no negativa de su argumento (la función rampa), donde $x$ es la entrada de la neurona.[^1]

## Intuición

Produce activación dispersa: en una red inicializada al azar solo alrededor del 50 % de las unidades ocultas se activan; el resto da exactamente cero.[^1]

Sufre menos el desvanecimiento del gradiente que las funciones sigmoides, que se saturan en ambas direcciones, y su cálculo solo requiere una comparación.[^1]

## Formalización

$\mathrm{ReLU}(x) = \max(0, x)$.[^2]

## Notación

- La derivada es 1 para $x > 0$ y 0 para $x < 0$; en $x = 0$ no es diferenciable y se toma 0 o 1 por convención.[^1]

## Casos de uso

Es una de las activaciones más populares en redes neuronales profundas, usada en visión por computador y reconocimiento de voz.[^1]

## Ejemplos

## Relacionados

- [[concepts/funcion-sigmoide]]
- [[concepts/funcion-softmax]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Rectifier (neural networks)», https://en.wikipedia.org/wiki/Rectifier_(neural_networks)
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
