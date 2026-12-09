---
aliases: [recurrent neural network (RNN)]
courses: [big-data-science]
tags: [redes-neuronales]
dependencies: [red-neuronal-artificial]
links: [aprendizaje-profundo, procesamiento-del-lenguaje-natural]
created: 2026-12-09T00:37-06:00
updated: 2026-12-09T00:37-06:00
---

# Red neuronal recurrente

> Red neuronal para datos secuenciales.

> [!abstract] Definición
> Tipo de red neuronal diseñada para datos secuenciales, como texto y series temporales.[^1]

## Intuición

## Formalización

Una RNN actualiza su estado oculto en cada paso temporal como h_t = tanh(W_hh h_{t-1} + W_xh x_t + b_h) y se entrena mediante retropropagación a través del tiempo (BPTT); variantes como LSTM y GRU usan compuertas para mitigar el desvanecimiento del gradiente.[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/red-neuronal-artificial]]
- [[concepts/aprendizaje-profundo]]
- [[concepts/procesamiento-del-lenguaje-natural]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=13]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): MathWorks / TopCoder, https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQF2fBMHuxR3QZa2IDnZY0lEhU6WnGO4NXEf7FK8OmQ4QrZJlg7CUcFKpnbyd76VcHBTt5dmmxuFJ1SmMMESoiVw5V--ZGGySWG26J87_2-WsIzWidzeaN9DMRj1JiDrEPo=
