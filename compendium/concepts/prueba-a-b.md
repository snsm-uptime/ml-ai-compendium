---
aliases: [A/B testing]
courses: [probabilidad-estadistica]
tags: [estadistica]
dependencies: [prueba-de-hipotesis, valor-p]
links: []
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Prueba A/B

> Comparación estadística de dos variantes por una métrica clave.

> [!abstract] Definición
> Una prueba A/B compara una variante nueva (B) con la actual (A) para determinar si la diferencia en una métrica clave, como la tasa de clics, es significativa.[^1][^2]

## Intuición

Las variantes se muestran al azar a los usuarios y la estadística decide cuál gana; hace falta un número suficiente de usuarios para un resultado útil.[^4]

## Formalización

Con tasas de conversión p_A y p_B, tasa global p y tamaños n_A y n_B, el estadístico es t = (p_A − p_B)/√(p(1 − p)(1/n_A + 1/n_B)).[^2]

El estadístico t se compara con un valor crítico de la distribución t según el nivel de significancia y los grados de libertad; si su magnitud lo supera, se rechaza H₀ (no hay diferencia entre A y B).[^2]

## Notación

## Casos de uso

Se usa para evaluar un nuevo diseño de página de aterrizaje por su tasa de clics en un botón de registro.[^1][^2][^3]

## Ejemplos

- [[examples/prueba_ab_tasa_conversion/prueba_ab_tasa_conversion]]: prueba A/B de tasas de conversión, distribución del valor p bajo H₀ y potencia

## Relacionados

- [[concepts/prueba-de-hipotesis]]
- [[concepts/valor-p]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=16]]
[^2]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=17]]
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=18]]
[^4]: ⚠️ Fuente externa (no provista por el dueño): Microsoft Learn, «What is A/B testing?», https://learn.microsoft.com/en-us/training/modules/implement-test-progressive-exposure-deployment/2-what-ab-testing
