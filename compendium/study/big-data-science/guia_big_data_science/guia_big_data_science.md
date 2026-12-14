---
jupyter:
  jupytext:
    formats: ipynb,md
    text_representation:
      extension: .md
      format_name: markdown
      format_version: '1.3'
      jupytext_version: 1.19.8
  kernelspec:
    display_name: ml-ai-compendium (3.12.4)
    language: python
    name: python3
---

# Big Data Science: guía de estudio interactiva

Este cuaderno recorre **cada tema del curso `big-data-science`** (Módulo 3, Tema 1: la IA y sus paradigmas; Tema 2: Big Data), tal como está compilado en tu bóveda. Cada sección tiene tres partes:

1. **Explicación**: las ideas, en orden de prerrequisitos, cada afirmación citada al concepto del que procede (`[<slug>](../../../concepts/<slug>.md)`, haz clic para abrir el archivo).
2. **Práctica**: ejercicios de programación que se califican automáticamente con pruebas ocultas, más pequeñas demostraciones con datos reales.
3. **Compruébalo tú**: preguntas interactivas (una respuesta, varias respuestas, emparejar, numéricas y *explica con tus propias palabras*).

Al final: un **marcador de progreso**, un **examen mixto** que saca más a menudo tus puntos débiles, y una lista de lo que este cuaderno añade **fuera del compendio**.

**Leyenda**

| Marca | Significado |
|---|---|
| `[x](../../../concepts/x.md)` | la afirmación procede de ese concepto de tu bóveda |
| ⚠️ | la afirmación se apoya en una fuente externa marcada en el concepto (`⚠️ Fuente externa`), no en el material de tu curso |
| 🧭 **Fuera del compendio** | conocimiento general añadido por esta guía; no está en tus fuentes |

**Cómo funciona la calificación**

- Tu **primer intento** es el que cuenta para el dominio. Un fallo te da otra oportunidad; un segundo fallo muestra la respuesta y la explicación.
- El orden de las opciones se baraja cada vez que ejecutas una celda de preguntas, así que repetir una sección es práctica real, no memoria de posiciones.
- Ejercicios de programación: reemplaza `raise NotImplementedError` con tu código y ejecuta la celda `check_…`. Si estás atascado, `show_solution("<id>")` muestra una solución de referencia, pero cuenta como fallo.
- El progreso se guarda en `progreso.json`, junto a este cuaderno, así que sobrevive a los reinicios. `reset_progress(True)` lo borra.

> No abras `bds_bank.py` ni `bds_quiz.py` mientras estudias: contienen las respuestas.

Ejecuta primero la siguiente celda.

```python jupyter={"is_executing": false}
import sys
from pathlib import Path

# make the helper modules importable whether the kernel starts here or at the repo root
for cand in (Path.cwd(), Path.cwd() / "compendium" / "study" / "big-data-science" / "guia_big_data_science"):
    if (cand / "bds_quiz.py").exists():
        sys.path.insert(0, str(cand.resolve()))
        break

import re
import numpy as np
import matplotlib.pyplot as plt
from bds_quiz import *

plt.rcParams["figure.dpi"] = 100
np.set_printoptions(precision=3, suppress=True)
```

## Mapa del curso

Léelo de arriba abajo: cada bloque se apoya en los de arriba.

```
Inteligencia artificial ─┬─ IA débil · IA fuerte · Superinteligencia
                         └─ Aprendizaje automático
                               ├─ Aprendizaje supervisado ── Regresión · Clasificación
                               │     (regresión lineal/logística, KNN, SVM, árbol, bosque)
                               │     └─ Evaluación: división entrenamiento-prueba · validación cruzada
                               │                    · validación retrospectiva / prospectiva
                               ├─ Aprendizaje no supervisado ── Agrupamiento (k-medias, jerárquico)
                               │                              └ Reducción de dimensionalidad (PCA, t-SNE)
                               ├─ Aprendizaje por refuerzo ── Q-Learning · Gradiente de política
                               └─ Aprendizaje profundo ── Red neuronal artificial → CNN · RNN · Modelo preentrenado
                                        ├─ Procesamiento del lenguaje natural (tokenización, lematización,
                                        │     etiquetado gramatical, análisis de sentimientos)
                                        └─ Visión por computadora (detección de objetos, segmentación)
Big Data ── V del Big Data · Almacenamiento distribuido → MapReduce · Computación en el borde
         └─ Gobernanza de datos · Ética en la IA → Sesgo algorítmico
```


---
# 1 · Inteligencia artificial (artificial intelligence)

**Definición.** La IA es la simulación de los procesos y funciones cognitivas humanos mediante sistemas computacionales capaces de **aprender, razonar, tomar decisiones y resolver problemas**. [inteligencia-artificial](../../../concepts/inteligencia-artificial.md)

**El ecosistema.** Un ecosistema de IA reúne cuatro cosas: métodos computacionales (**algoritmos**), datos masivos (**Big Data**), el desarrollo de **modelos predictivos** y **normas o directrices éticas**, todo ello sobre hardware especializado como las **GPU y las TPU**. [inteligencia-artificial](../../../concepts/inteligencia-artificial.md)

**Cinco principios fundamentales** [inteligencia-artificial](../../../concepts/inteligencia-artificial.md):

1. automatización inteligente
2. adaptabilidad y aprendizaje continuo
3. interpretación y explicación
4. ética y responsabilidad
5. colaboración humano–máquina

**Un campo interdisciplinar.** La IA se nutre de la informática, las matemáticas y la estadística (modelado, teoría de la información), la neurociencia, la filosofía (ética, epistemología, lógica) y la ingeniería. [inteligencia-artificial](../../../concepts/inteligencia-artificial.md)

### Tres tipos de IA, según su alcance

| Tipo | Qué es | Estado | Ejemplos |
|---|---|---|---|
| **IA débil** (narrow AI) | especializada en **una** tarea, sin nada más allá | la mayor parte de la IA actual; incluye el aprendizaje supervisado, no supervisado y por refuerzo | reconocimiento de voz, chatbots, recomendadores, reconocimiento facial, asistentes virtuales |
| **IA fuerte** (general AI) | replicaría la **amplitud** de la cognición humana en muchos dominios | objetivo teórico, no alcanzado | ninguno |
| **Superinteligencia** | **superaría** a la inteligencia humana en todos los aspectos | especulativa (futurismo, ciencia ficción) | ninguno |

Fuentes: [ia-debil](../../../concepts/ia-debil.md) · [ia-fuerte](../../../concepts/ia-fuerte.md) · [superinteligencia](../../../concepts/superinteligencia.md)

**Aplicaciones por sector** [inteligencia-artificial](../../../concepts/inteligencia-artificial.md): salud (diagnóstico asistido, descubrimiento de fármacos, medicina personalizada), automoción (vehículos autónomos, optimización de rutas), finanzas (predicción de mercados, análisis de riesgo, detección de fraude), comercio (recomendaciones, chatbots), industria (mantenimiento predictivo, cadena de suministro), educación (tutores inteligentes) y administración pública.

```python jupyter={"is_executing": false}
quiz("ia")
```

---
# 2 · Aprendizaje automático (machine learning) y sus paradigmas

**Definición.** El aprendizaje automático es la **rama de la IA** que desarrolla algoritmos y modelos que **aprenden patrones a partir de datos** y mejoran su rendimiento con la experiencia, **sin estar programados explícitamente para cada acción**. [aprendizaje-automatico](../../../concepts/aprendizaje-automatico.md)

Se divide en tres categorías, distinguidas por **cómo son los datos de entrenamiento** [aprendizaje-automatico](../../../concepts/aprendizaje-automatico.md):

| Paradigma | Datos de entrenamiento | Objetivo | Ejemplos del curso |
|---|---|---|---|
| **Aprendizaje supervisado** | **etiquetados**: se conoce la salida correcta | predecir o clasificar observaciones nuevas | precios de casas, filtrado de spam, clasificación de imágenes |
| **Aprendizaje no supervisado** | **sin etiquetar** | descubrir patrones y estructuras ocultas | segmentación de clientes, patrones de compra frecuentes |
| **Aprendizaje por refuerzo** | no hay conjunto de datos: un **agente interactúa con un entorno** y recibe recompensas o castigos | maximizar la recompensa acumulada | control de robots, agentes de juegos |

Fuentes: [aprendizaje-supervisado](../../../concepts/aprendizaje-supervisado.md) · [aprendizaje-no-supervisado](../../../concepts/aprendizaje-no-supervisado.md) · [aprendizaje-por-refuerzo](../../../concepts/aprendizaje-por-refuerzo.md)

**Aprendizaje profundo** (deep learning) es un enfoque de ML basado en redes neuronales; tiene sección propia (7). [aprendizaje-profundo](../../../concepts/aprendizaje-profundo.md)

**Casos de uso** que menciona el curso: detección de fraude en transacciones financieras, reconocimiento de voz e imágenes, y recomendaciones personalizadas en plataformas de streaming. [aprendizaje-automatico](../../../concepts/aprendizaje-automatico.md)

> 💡 **Regla práctica.** Pregúntate *"¿qué me da el dato?"* Una etiqueta por fila → supervisado. Filas sin etiqueta → no supervisado. Solo una recompensa tras actuar → refuerzo.

```python jupyter={"is_executing": false}
quiz("ml")
```

---
# 3 · Aprendizaje supervisado (supervised learning)

El modelo se entrena con **datos etiquetados**, en los que se conoce la salida correcta, para **predecir o clasificar observaciones nuevas**. [aprendizaje-supervisado](../../../concepts/aprendizaje-supervisado.md) Se divide según el tipo de salida:

- **Regresión** (regression): la salida es **continua**. El objetivo es una función que asigne las entradas a ese valor continuo, por ejemplo precios de viviendas o ingresos. [regresion](../../../concepts/regresion.md)
- **Clasificación** (classification): la salida es una **etiqueta o categoría predefinida**, por ejemplo detección de spam o categorías de imágenes. [clasificacion](../../../concepts/clasificacion.md)

⚠️ Los problemas de clasificación pueden ser binarios, multiclase o multietiqueta; se evalúan con la matriz de confusión, la precisión, la sensibilidad, el F1-score y el ROC-AUC. La regresión se evalúa con MAE, MSE, RMSE y R². [clasificacion](../../../concepts/clasificacion.md) · [regresion](../../../concepts/regresion.md)

### Modelos que enumera el curso [aprendizaje-supervisado](../../../concepts/aprendizaje-supervisado.md)

| Modelo | Idea en una línea | Concepto |
|---|---|---|
| **Regresión lineal** | relación lineal entre las variables de entrada y una salida continua | [regresion-lineal](../../../concepts/regresion-lineal.md) |
| **Regresión logística** | estima la **probabilidad** de que una instancia pertenezca a una clase; se usa para la **clasificación binaria** | [regresion-logistica](../../../concepts/regresion-logistica.md) |
| **K vecinos más cercanos** (KNN) | clasifica una instancia según la **clase mayoritaria de sus vecinos más cercanos** | [k-vecinos-mas-cercanos](../../../concepts/k-vecinos-mas-cercanos.md) |
| **Máquina de soporte vectorial** (SVM) | encuentra el **hiperplano óptimo** que mejor separa las clases | [maquina-de-soporte-vectorial](../../../concepts/maquina-de-soporte-vectorial.md) |
| **Árbol de decisión** | divide los datos según variables con preguntas de sí/no | [arbol-de-decision](../../../concepts/arbol-de-decision.md) |
| **Bosque aleatorio** | combina muchos árboles de decisión | [bosque-aleatorio](../../../concepts/bosque-aleatorio.md) |

La regresión lineal y logística, las SVM, los árboles de decisión y los bosques aleatorios se estudian en profundidad en tu curso de `machine-learning`; aquí el curso solo te pide reconocerlos.

### KNN en detalle

⚠️ KNN es un aprendiz **perezoso, basado en instancias y no paramétrico**: no tiene una fase de entrenamiento explícita. Memoriza el conjunto de datos y, como se basa en **distancias**, necesita que las variables estén **escaladas** antes. [k-vecinos-mas-cercanos](../../../concepts/k-vecinos-mas-cercanos.md)

Veamos regresión y clasificación lado a lado, y luego por qué importa el escalado en KNN.

```python jupyter={"is_executing": false}
# Demo: the same inputs, a continuous target (regression) vs a label (classification)
from sklearn.linear_model import LinearRegression, LogisticRegression

rng = np.random.default_rng(0)
size = rng.uniform(40, 200, 120)                                   # m² of a house
price = 1.5 * size + rng.normal(0, 25, size.size)                  # continuous output → regression
expensive = (price > 180).astype(int)                              # label output → classification

reg = LinearRegression().fit(size[:, None], price)
clf = LogisticRegression().fit(size[:, None], expensive)
grid = np.linspace(40, 200, 200)[:, None]

fig, ax = plt.subplots(1, 2, figsize=(11, 3.5))
ax[0].scatter(size, price, s=12, alpha=.6); ax[0].plot(grid, reg.predict(grid), "r")
ax[0].set(title="Regresión: predict the price", xlabel="size (m²)", ylabel="price (k€)")
ax[1].scatter(size, expensive, s=12, alpha=.6); ax[1].plot(grid, clf.predict_proba(grid)[:, 1], "r")
ax[1].set(title="Clasificación: P(expensive) with logistic regression", xlabel="size (m²)", ylabel="class / probability")
plt.tight_layout(); plt.show()
```

### ✍️ Ejercicio 3.1: KNN desde cero

Escribe `knn_predict(X_train, y_train, x, k)`: calcula la **distancia euclídea** desde `x` a cada fila de entrenamiento, toma las `k` más cercanas y devuelve la **etiqueta más frecuente** entre ellas.

<details><summary>Pista</summary>

`np.linalg.norm(X_train - x, axis=1)` da todas las distancias a la vez; `np.argsort` las ordena; `np.unique(..., return_counts=True)` cuenta las etiquetas.
</details>

```python
import math
from sklearn.neighbors import KNeighborsClassifier
from collections import Counter

def euclidean(a,b):
    return math.sqrt(sum((ai-bi)**2 for ai,bi in zip(a,b)))

def knn_predict_one_py(X_train, y_train, x, k=5):
    distances = [(euclidean(row, x), label) for row, label in zip(X_train, y_train)]
    k_nearest = sorted(distances, key=lambda d: d[0])[:k]
    labels = [label for _, label in k_nearest]
    return Counter(labels).most_common(1)[0][0]

def knn_predict_one_np(X_train, y_train, x, k=5):
    X_train, y_train, x = np.asarray(X_train, float), np.asarray(y_train), np.asarray(x, float)
    # 1. distances to every row at once (broadcasting: (n, d) - (d,) -> (n, d))
    d = np.linalg.norm(X_train - x, axis=1)
    # 2. indices of the k smallest distances
    nearest = np.argsort(d, kind="stable")[:k]
    # 3. majority vote
    labels, counts = np.unique(y_train[nearest], return_counts=True)
    return labels[np.argmax(counts)]

def knn_predict_one_sk(X_train, y_train, x, k=5):
    # fastest irl
    model = KNeighborsClassifier(n_neighbors=k, algorithm="brute")  # metric defaults to Euclidean
    model.fit(X_train, y_train)
    return model.predict(np.asarray(x).reshape(1, -1))[0]

def knn_predict(X_train, y_train, x, k):
    return knn_predict_one_sk(X_train, y_train, x , k)
```

```python
check_knn(knn_predict)
```

Ahora usa **tu** `knn_predict` sobre el conjunto de datos de vinos (13 variables químicas en escalas muy distintas), con y sin escalado.

⚠️ La afirmación que se pone a prueba: KNN necesita variables escaladas porque depende de las distancias. [k-vecinos-mas-cercanos](../../../concepts/k-vecinos-mas-cercanos.md)

```python
from sklearn.datasets import load_wine
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler

X, y = load_wine(return_X_y=True)
X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.3, random_state=0, stratify=y)
print("feature ranges (max − min):", np.round(X.max(0) - X.min(0), 1))

def accuracy(Xtr, Xte, k=5):
    preds = [knn_predict(Xtr, y_tr, x, k) for x in Xte]
    return np.mean(np.array(preds) == y_te)

sc = StandardScaler().fit(X_tr)          # fit on train only, then apply to both
print(f"accuracy without scaling: {accuracy(X_tr, X_te):.3f}")
print(f"accuracy with scaling:    {accuracy(sc.transform(X_tr), sc.transform(X_te)):.3f}")
```

**Lo que deberías ver:** sin escalar, *proline* (rango ≈ 1 400) domina todas las demás variables en la distancia, y la precisión cae bruscamente. Estandarizar pone las 13 variables en igualdad de condiciones.

🧭 **Fuera del compendio:** ajustar el escalador solo con la partición de entrenamiento, para que el conjunto de prueba no se filtre en el preprocesado, es práctica estándar, pero no aparece en tus fuentes de big-data-science.

```python
quiz("supervisado")
```

---
# 4 · Evaluación de modelos

### División entrenamiento-prueba (train-test split)

La **división tradicional** reserva **70–80 %** de los datos para entrenamiento y **20–30 %** para validación. La parte de validación sirve para **evaluar el modelo durante el entrenamiento, ajustar hiperparámetros y tomar decisiones de diseño**. [division-entrenamiento-prueba](../../../concepts/division-entrenamiento-prueba.md)

> **Discrepancia en tu bóveda.** ⚠️ El concepto también recoge 80/20, 67/33 y 50/50 como proporciones habituales, según una fuente externa. La del curso, 70–80 / 20–30, es la que debes saber para el examen.

Con **clases desbalanceadas**, usa una división **estratificada**. Con **series temporales**, usa **Time Series Split** para conservar el orden temporal. Con **grupos** (p. ej., varias filas por paciente), usa **GroupKFold** para mantener cada grupo intacto. [division-entrenamiento-prueba](../../../concepts/division-entrenamiento-prueba.md)

### Validación cruzada (cross-validation)

En la validación cruzada **k-fold** los datos se dividen en **k bloques**. El modelo se entrena **k veces**, cada vez con **k − 1 bloques**, y se valida en el bloque restante; los k resultados se **promedian**. [validacion-cruzada](../../../concepts/validacion-cruzada.md)

```
bloque:  1     2     3     4     5
ciclo 1: [VAL] train train train train
ciclo 2: train [VAL] train train train
...
ciclo 5: train train train train [VAL]      → puntuación = media de las 5 validaciones
```

### Validación retrospectiva frente a prospectiva

| | **Retrospectiva** (retrospective) | **Prospectiva** (prospective) |
|---|---|---|
| Datos usados | datos **históricos** disponibles hasta cierto punto en el pasado | datos **futuros** que llegan **después** de entrenar y validar el modelo |
| Riesgo | los datos pueden haberse usado en el entrenamiento o la validación, lo que **puede sesgar** el resultado | más cercana al **uso real** |
| Fuentes | [validacion-retrospectiva](../../../concepts/validacion-retrospectiva.md) | [validacion-prospectiva](../../../concepts/validacion-prospectiva.md) |

⚠️ En la práctica, la validación prospectiva **congela** el modelo entrenado y lo evalúa con datos recogidos en tiempo real, en entornos críticos como la salud o las finanzas, detectando la **deriva de los datos** y los problemas operativos antes de la aprobación regulatoria. En los marcos regulatorios actuales (FDA, EMA, EU GMP Anexo 15), la validación retrospectiva sin protocolos previos ha sido desplazada por el enfoque prospectivo a lo largo de todo el ciclo de vida. [validacion-prospectiva](../../../concepts/validacion-prospectiva.md) · [validacion-retrospectiva](../../../concepts/validacion-retrospectiva.md)


### ✍️ Ejercicio 4.1: índices de k-fold

Escribe `kfold_indices(n, k)` que devuelva una lista de `k` pares `(train_idx, val_idx)` sobre los índices `0 … n−1`:

- cada índice aparece en **exactamente un** bloque de validación;
- los tamaños de los bloques difieren **como máximo en 1** (cuando `k` no divide a `n`);
- cada `train_idx` contiene todo lo que **no** está en el `val_idx` de ese bloque.

<details><summary>Pista</summary>

`np.array_split(np.arange(n), k)` crea los k trozos; `np.setdiff1d` da el complementario.
</details>

```python
from sklearn.model_selection import KFold

def kfold_indices(n, k):
    kf = KFold(n_splits=k)
    return list(kf.split(np.arange(n)))
```

```python
check_kfold(kfold_indices)
```

Usa tus bloques para validar cruzadamente un clasificador sobre los datos de vino. Las filas están **ordenadas por clase**, así que observa qué contiene cada bloque de validación si no las mezclas antes.

🧭 **Fuera del compendio:** mezclar antes de k-fold (cuando las filas no están ordenadas temporalmente) es práctica habitual, no aparece en tus fuentes.

```python
from sklearn.datasets import load_wine
from sklearn.linear_model import LogisticRegression
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

X, y = load_wine(return_X_y=True)
model = make_pipeline(StandardScaler(), LogisticRegression(max_iter=1000))

from sklearn.model_selection import KFold

def cal(X, y, label, k=5):
    scores = []
    print(label)
    kf = KFold(n_splits=k, shuffle=True, random_state=0)
    for f, (tr, va) in enumerate(kf.split(X), 1):
        model.fit(X[tr], y[tr])
        scores.append(model.score(X[va], y[va]))
        print(f"  fold {f}: classes in validation = {np.bincount(y[va], minlength=3)}  accuracy {scores[-1]:.3f}")
    print(f"  mean {np.mean(scores):.3f} ± {np.std(scores):.3f}\n")

def cv_report(X, y, label, k=5):
    scores = []
    print(label)
    for f, (tr, va) in enumerate(kfold_indices(len(X), k), 1):
        model.fit(X[tr], y[tr])
        scores.append(model.score(X[va], y[va]))
        print(f"  fold {f}: classes in validation = {np.bincount(y[va], minlength=3)}  accuracy {scores[-1]:.3f}")
    print(f"  mean {np.mean(scores):.3f} ± {np.std(scores):.3f}\n")

cv_report(X, y, "SORTED rows (wine is ordered by class 0, 1, 2):")
perm = np.random.default_rng(0).permutation(len(X))
cal(X, y, "KFold Shuffle Rows")
cv_report(X[perm], y[perm], "Permutation Shuffle")
```

Con las filas ordenadas, cada bloque de validación contiene solo una o dos clases, así que ningún bloque se parece a los datos que el modelo encontrará, y las puntuaciones por bloque son menos fiables aunque la media parezca correcta. Los bloques mezclados reflejan cada uno la mezcla global de clases, que es justo lo que garantiza por construcción una división **estratificada**.

**Retrospectiva frente a prospectiva, simulada.** Un modelo se entrena con 12 meses de datos y luego el mundo cambia (*deriva de datos*). La puntuación retrospectiva usa los mismos meses históricos; la prospectiva usa los meses que llegan después de congelar el modelo.

🧭 **Fuera del compendio:** el escenario de deriva es sintético, construido para ilustrar los dos conceptos.

```python
rng = np.random.default_rng(42)
months = np.repeat(np.arange(18), 200)
x = rng.normal(size=(months.size, 2))
shift = np.where(months < 12, 0.0, 0.3 * (months - 11))          # the boundary starts moving after month 11
y = (x[:, 0] + 0.5 * x[:, 1] + rng.normal(0, .3, months.size) > shift).astype(int)

past, future = months < 12, months >= 12
frozen = LogisticRegression().fit(x[past], y[past])               # trained and frozen at the end of month 11

print(f"retrospective accuracy (historical months 0–11): {frozen.score(x[past], y[past]):.3f}")
print(f"prospective accuracy   (months 12–17, after freezing): {frozen.score(x[future], y[future]):.3f}")
acc = [frozen.score(x[months == m], y[months == m]) for m in range(18)]
plt.figure(figsize=(8, 3)); plt.plot(range(18), acc, "o-"); plt.axvline(11.5, color="gray", ls="--")
plt.text(11.7, min(acc), "model frozen", color="gray"); plt.ylabel("accuracy"); plt.xlabel("month")
plt.title("A retrospective score can be optimistic; prospective data reveals drift"); plt.show()
```

```python
quiz("evaluacion")
```

---
# 5 · Aprendizaje no supervisado (unsupervised learning)

El aprendizaje no supervisado trabaja con **datos sin etiquetar**, sin información sobre las salidas esperadas, para **descubrir patrones y estructuras intrínsecas**. [aprendizaje-no-supervisado](../../../concepts/aprendizaje-no-supervisado.md) Sus dos tipos principales son el **agrupamiento** (clustering) y la **asociación** (association); también abarca técnicas de **reducción de dimensionalidad** como PCA y t-SNE. [aprendizaje-no-supervisado](../../../concepts/aprendizaje-no-supervisado.md) Casos de uso: segmentación de clientes o de mercado por comportamiento de compra, y análisis de patrones de compra frecuentes.

## 5.1 Agrupamiento (clustering)

El agrupamiento identifica **grupos (clústeres)** en datos sin etiquetar según su similitud; el curso nombra **K-medias** y el **agrupamiento jerárquico**. [agrupamiento](../../../concepts/agrupamiento.md)

**K-medias** (k-means) agrupa los datos en **k clústeres** según su similitud. [k-medias](../../../concepts/k-medias.md) Minimiza la suma de distancias cuadráticas dentro de cada clúster hasta sus centroides:

$$\arg\min_S \sum_{i=1}^{k} \sum_{x \in S_i} \lVert x - \mu_i \rVert^2$$

donde $S_i$ son los puntos del clúster $i$ y $\mu_i$ su centroide. [k-medias](../../../concepts/k-medias.md)

⚠️ El algoritmo estándar de **Lloyd** alterna dos pasos hasta converger: **(1) asignar** cada punto al centroide más cercano; **(2) actualizar** cada centroide a la media de sus puntos. **k debe fijarse de antemano**, y un k malo da malos resultados. Supone **clústeres esféricos y separables**, así que los valores atípicos o las formas basadas en densidad lo perjudican. [k-medias](../../../concepts/k-medias.md)

**El agrupamiento jerárquico** organiza los datos en un **árbol** según su similitud. [agrupamiento-jerarquico](../../../concepts/agrupamiento-jerarquico.md) ⚠️ Construye un **dendrograma sin fijar k de antemano**, de forma **aglomerativa** (de abajo arriba: fusionar) o **divisiva** (de arriba abajo: dividir), usando un criterio de **enlace**: simple, completo, promedio o Ward. [agrupamiento-jerarquico](../../../concepts/agrupamiento-jerarquico.md)

### ✍️ Ejercicio 5.1: un paso de k-medias

Escribe `kmeans_step(X, centroids)` que devuelva `(labels, new_centroids)`:

- `labels[i]` = índice del centroide más cercano a `X[i]` (euclídea);
- `new_centroids[j]` = media de los puntos etiquetados como `j`; **si un clúster está vacío, conserva su centroide anterior**.

<details><summary>Pista</summary>

Broadcasting: `X[:, None, :] - centroids[None, :, :]` tiene forma (n, k, d). Eleva al cuadrado, suma sobre el último eje y aplica `argmin(axis=1)`.
</details>

```python jupyter={"is_executing": false}
import numpy as np
from sklearn.metrics import pairwise_distances_argmin

def kmeans_step(X, centroids):
    labels = pairwise_distances_argmin(X, centroids, metric="euclidean")
    new_centroids = centroids.astype(float).copy()
    for j in range(len(centroids)):
        members = X[labels == j]
        if len(members) > 0:
            new_centroids[j] = members.mean(axis=0)
    return labels, new_centroids
```

```python jupyter={"is_executing": false}
check_kmeans_step(kmeans_step)
```

```python
# Run YOUR step to convergence on three blobs and watch the objective fall
from sklearn.datasets import make_blobs

Xb, _ = make_blobs(n_samples=300, centers=3, cluster_std=1.0, random_state=1)
labels, C, inertia = run_kmeans(kmeans_step, Xb, k=3, iters=8, seed=3)

fig, ax = plt.subplots(1, 2, figsize=(11, 3.6))
ax[0].scatter(*Xb.T, c=labels, s=12, cmap="viridis"); ax[0].scatter(*C.T, c="red", marker="X", s=200)
ax[0].set_title("Clusters found by your k-means")
ax[1].plot(range(1, len(inertia) + 1), inertia, "o-"); ax[1].set(title="Objective (sum of squared distances)", xlabel="iteration")
plt.tight_layout(); plt.show()
```

```python
# Same data and same starting centroids, but with sklearn's KMeans as the reference
from sklearn.cluster import KMeans
from sklearn.metrics import adjusted_rand_score

rng = np.random.default_rng(3)                      # same seed run_kmeans uses
C0 = Xb[rng.choice(len(Xb), 3, replace=False)].astype(float)
km = KMeans(n_clusters=3, init=C0, n_init=1, max_iter=300, tol=0.0, algorithm="lloyd").fit(Xb)

print("your SSE:    ", round(float(inertia[-1]), 3))
print("sklearn SSE: ", round(km.inertia_, 3), "| iterations:", km.n_iter_)
print("label agreement (ARI):", round(adjusted_rand_score(labels, km.labels_), 4))

fig, ax = plt.subplots(1, 2, figsize=(11, 3.6))
ax[0].scatter(*Xb.T, c=labels, s=12, cmap="viridis"); ax[0].scatter(*C.T, c="red", marker="X", s=200)
ax[0].set_title("Your k-means")
ax[1].scatter(*Xb.T, c=km.labels_, s=12, cmap="viridis"); ax[1].scatter(*km.cluster_centers_.T, c="red", marker="X", s=200)
ax[1].set_title("sklearn KMeans")
plt.tight_layout(); plt.show()
```

El agrupamiento jerárquico parte de la misma idea: el **dendrograma** muestra cada fusión, y después eliges el número de clústeres cortándolo a alguna altura.

```python
from scipy.cluster.hierarchy import dendrogram, linkage, fcluster

Xs, _ = make_blobs(n_samples=30, centers=3, cluster_std=0.8, random_state=4)
Z = linkage(Xs, method="ward")                       # agglomerative, Ward linkage
fig, ax = plt.subplots(1, 2, figsize=(11, 3.6))
dendrogram(Z, ax=ax[0], color_threshold=8); ax[0].axhline(8, ls="--", c="gray"); ax[0].set_title("Dendrogram (cut at height 8)")
ax[1].scatter(*Xs.T, c=fcluster(Z, t=8, criterion="distance"), cmap="viridis"); ax[1].set_title("Clusters from the cut")
plt.tight_layout(); plt.show()
```

## 5.2 Reducción de dimensionalidad (dimensionality reduction)

⚠️ Reduce el número de variables de entrada, **seleccionando** o **extrayendo** características, para mitigar la **maldición de la dimensionalidad**, el **sobreajuste** y el **coste computacional**. [reduccion-de-dimensionalidad](../../../concepts/reduccion-de-dimensionalidad.md) El curso nombra dos técnicas [reduccion-de-dimensionalidad](../../../concepts/reduccion-de-dimensionalidad.md):

- **Análisis de componentes principales** (PCA): reduce dimensiones **conservando la mayor variabilidad posible**. [analisis-de-componentes-principales](../../../concepts/analisis-de-componentes-principales.md)
  ⚠️ Receta: **estandarizar** las variables → calcular la **matriz de covarianzas** → extraer sus **autovectores y autovalores**, ordenados de mayor a menor → **proyectar** sobre esas direcciones ortogonales de máxima varianza. [analisis-de-componentes-principales](../../../concepts/analisis-de-componentes-principales.md)
- **t-SNE**: **visualiza** datos de alta dimensión en un espacio de baja dimensión **manteniendo las relaciones** entre puntos; es una proyección **no lineal**. [t-sne](../../../concepts/t-sne.md)
  ⚠️ Modela las similitudes locales con una **gaussiana** en el espacio original y una **t de Student con un grado de libertad** en el reducido, y minimiza su **divergencia de Kullback–Leibler** mediante descenso de gradiente. [t-sne](../../../concepts/t-sne.md)

### ✍️ Ejercicio 5.2: PCA a partir de la matriz de covarianzas

Escribe `pca(X, n_components)` que devuelva `(Z, explained_ratio)`:

- centra `X` (llega ya estandarizada, así que basta con centrarla);
- matriz de covarianzas → descomposición en autovalores → ordenar por autovalor, del mayor al menor;
- `Z` = datos centrados proyectados sobre los primeros `n_components` autovectores;
- `explained_ratio[j]` = autovalor *j* / suma de **todos** los autovalores.

<details><summary>Pista</summary>

`np.cov(Xc, rowvar=False)`, luego `np.linalg.eigh` (para matrices simétricas; devuelve los autovalores en orden **ascendente**). Los signos de los autovectores son arbitrarios; el verificador acepta cualquiera de los dos.
</details>

```python
def pca(X, n_components):
    # your code here
    raise NotImplementedError
```

```python
check_pca(pca)
```

```python
# PCA (yours) vs t-SNE on 8×8 handwritten digits: 64 dimensions → 2
from sklearn.datasets import load_digits
from sklearn.manifold import TSNE
from sklearn.preprocessing import StandardScaler

Xd, yd = load_digits(return_X_y=True)
Xd_s = StandardScaler().fit_transform(Xd)
Zp, ratio = pca(Xd_s, 2)
Zt = TSNE(n_components=2, random_state=0, init="pca").fit_transform(Xd_s)

fig, ax = plt.subplots(1, 2, figsize=(12, 4.6))
for a, Zx, title in [(ax[0], Zp, f"PCA (linear): keeps {ratio.sum():.0%} of the variance"), (ax[1], Zt, "t-SNE (nonlinear): keeps local neighbourhoods")]:
    sc_ = a.scatter(*Zx.T, c=yd, cmap="tab10", s=6); a.set_title(title); a.set_xticks([]); a.set_yticks([])
fig.colorbar(sc_, ax=ax, label="digit"); plt.show()
```

**Lee la gráfica:** las dos direcciones de PCA conservan la mayor parte de la *varianza*, pero los dígitos se solapan. t-SNE conserva *quién está cerca de quién*, así que los diez dígitos se separan en islas. 🧭 **Fuera del compendio:** en t-SNE, los ejes y las distancias *entre* islas no tienen significado, y por eso se usa para visualizar y no como entrada de un modelo.

```python
quiz("no_supervisado")
```

---
# 6 · Aprendizaje por refuerzo (reinforcement learning)

Un **agente** aprende **interactuando con un entorno**, por ensayo y error, recibiendo **recompensas o castigos** por sus acciones, para **maximizar la recompensa acumulada**. [aprendizaje-por-refuerzo](../../../concepts/aprendizaje-por-refuerzo.md)

El bucle de interacción enlaza el **entorno**, el **estado**, la **recompensa** y el **agente**, que selecciona un algoritmo y elige la mejor **acción**. [aprendizaje-por-refuerzo](../../../concepts/aprendizaje-por-refuerzo.md)

```
           acción aₜ
   ┌──────────────────────┐
   │                      ▼
 Agente               Entorno
   ▲                      │
   └──────────────────────┘
      estado sₜ₊₁, recompensa rₜ₊₁
```

Casos de uso: **robots** que aprenden tareas concretas y **agentes en juegos de estrategia o arcade**. [aprendizaje-por-refuerzo](../../../concepts/aprendizaje-por-refuerzo.md)

### Dos familias que nombra el curso

**Q-Learning** aprende a tomar decisiones óptimas a partir de recompensas: aprende el **valor de cada acción en cada estado**. [q-learning](../../../concepts/q-learning.md) ⚠️ Es **sin modelo** y **fuera de política**, y actualiza una **tabla Q** con la regla de Bellman [q-learning](../../../concepts/q-learning.md):

$$Q(s,a) \leftarrow Q(s,a) + \alpha\,\big[\,R(s,a) + \gamma \max_{a'} Q(s',a') - Q(s,a)\,\big]$$

con tasa de aprendizaje $\alpha$ y factor de descuento $\gamma$.

**El gradiente de política** (policy gradient) **optimiza la política directamente**. [gradiente-de-politica](../../../concepts/gradiente-de-politica.md) ⚠️ Maximiza el retorno esperado $J(\theta) = \mathbb{E}[R(\tau)]$ mediante **ascenso** por gradiente, usando $\nabla_\theta J(\theta) = \mathbb{E}\big[\sum_t \nabla_\theta \log \pi_\theta(a_t \mid s_t)\, G_t\big]$. [gradiente-de-politica](../../../concepts/gradiente-de-politica.md)

### ✍️ Ejercicio 6.1: la actualización de Q-learning

Escribe `q_update(Q, s, a, r, s_next, alpha, gamma, done)` que aplique la regla anterior a `Q[s, a]` y devuelva `Q`.

🧭 **Fuera del compendio:** cuando `done` es `True` (el episodio terminó en una meta o en un agujero) no hay un estado siguiente que mirar, así que el objetivo es simplemente `r`. Esta convención para estados terminales es estándar, pero no aparece en tus fuentes.

<details><summary>Pista</summary>

`target = r if done else r + gamma * Q[s_next].max()`, y luego mueve `Q[s, a]` una fracción `alpha` hacia `target`.
</details>

```python
def q_update(Q, s, a, r, s_next, alpha, gamma, done):
    # your code here
    raise NotImplementedError
```

```python
check_q_update(q_update)
```

Ahora **tu** actualización entrena a un agente en un mundo de cuadrícula 4×4. `S` = inicio, `G` = meta (+1), `X` = agujero (−1), `#` = muro, y cada paso cuesta −0.04. El agente explora con ε-greedy (acción aleatoria el 20 % de las veces). 🧭 El mundo de cuadrícula es una ilustración clásica, no forma parte de tus fuentes.

```python
Q = run_gridworld(q_update, episodes=600)
```

Pruébalo: cambia `gamma` a `0.0` (`run_gridworld(q_update, gamma=0.0)`). Sin mirar hacia delante, solo aprenden las casillas junto a la meta, y la política en el resto es arbitraria. Ese es el papel de γ en la fórmula.

```python
quiz("refuerzo")
```

---
# 7 · Aprendizaje profundo (deep learning)

El aprendizaje profundo es un enfoque de aprendizaje automático **basado en redes neuronales** que puede procesar **datos complejos como imágenes y texto**. [aprendizaje-profundo](../../../concepts/aprendizaje-profundo.md) Incluye arquitecturas especializadas: **CNN**, **RNN** y **modelos de lenguaje preentrenados**. [aprendizaje-profundo](../../../concepts/aprendizaje-profundo.md)

### Red neuronal artificial (artificial neural network)

Un enfoque que imita la estructura y el funcionamiento de las **redes neuronales biológicas** del cerebro para procesar datos complejos. [red-neuronal-artificial](../../../concepts/red-neuronal-artificial.md) ⚠️ Cada neurona artificial calcula una **suma ponderada de sus entradas más un sesgo** y la pasa por una **activación no lineal**, $f\big(\sum_i w_i x_i + b\big)$; la red aprende ajustando los pesos con **retropropagación y descenso de gradiente**. [red-neuronal-artificial](../../../concepts/red-neuronal-artificial.md)

| Arquitectura | Especializada en | Mecanismo clave (⚠️ externo) |
|---|---|---|
| **Red neuronal convolucional** (CNN) | **imágenes**, reconocimiento visual [red-neuronal-convolucional](../../../concepts/red-neuronal-convolucional.md) | capas convolucionales con **pesos compartidos** y **campos receptivos locales**, activaciones no lineales (ReLU), **agrupamiento** (pooling) para submuestrear e invarianza a la traslación, y capas finales totalmente conectadas |
| **Red neuronal recurrente** (RNN) | **datos secuenciales**: texto, series temporales [red-neuronal-recurrente](../../../concepts/red-neuronal-recurrente.md) | estado oculto $h_t = \tanh(W_{hh}h_{t-1} + W_{xh}x_t + b_h)$, entrenada con retropropagación a través del tiempo; las puertas **LSTM/GRU** mitigan el **desvanecimiento del gradiente** |
| **Modelo de lenguaje preentrenado** | tareas de PLN; p. ej., BERT, GPT-3, Transformer [modelo-de-lenguaje-preentrenado](../../../concepts/modelo-de-lenguaje-preentrenado.md) | **preentrenamiento autosupervisado** sobre corpus masivos (predicción del siguiente token o enmascarada), y luego **ajuste fino** o **prompting** |

### ✍️ Ejercicio 7.1: una neurona

Escribe `neuron(x, w, b, activation)` que devuelva $f(w \cdot x + b)$, con `activation` igual a `"relu"` ($\max(0, z)$) o `"sigmoid"` ($1/(1+e^{-z})$).

```python
def neuron(x, w, b, activation):
    # your code here
    raise NotImplementedError
```

```python
check_neuron(neuron)
```

### ✍️ Ejercicio 7.2: la convolución dentro de una CNN

Escribe `conv2d(image, kernel)`: desliza el núcleo sobre la imagen (paso 1, **sin relleno**), y en cada posición devuelve la suma del producto elemento a elemento. Una imagen `H×W` con un núcleo `kh×kw` da un mapa de `(H−kh+1)×(W−kw+1)`.

🧭 **Fuera del compendio:** como las librerías de CNN, no inviertas el núcleo (estrictamente, esto es *correlación cruzada*). Las convenciones de paso y relleno no se describen en tus fuentes.

```python
def conv2d(image, kernel):
    # your code here
    raise NotImplementedError
```

```python
check_conv2d(conv2d)
```

```python
from sklearn.datasets import load_digits

# Your conv2d as a feature detector: the same small kernel, shared across every position of the image
img = load_digits().images[0]                         # an 8×8 "0"
kernels = {"vertical edges": np.array([[1, 0, -1]] * 3, float),
           "horizontal edges": np.array([[1, 0, -1]] * 3, float).T}
fig, ax = plt.subplots(1, 3, figsize=(9, 3))
ax[0].imshow(img, cmap="gray_r"); ax[0].set_title("input")
for a, (name, k) in zip(ax[1:], kernels.items()):
    fmap = np.maximum(conv2d(img, k), 0)              # ReLU after the convolution
    a.imshow(fmap, cmap="magma"); a.set_title(f"{name} → ReLU")
for a in ax: a.axis("off")
plt.tight_layout(); plt.show()
```

```python
quiz("profundo")
```

---
# 8 · Procesamiento del lenguaje natural (PLN)

El PLN es la rama de la IA dedicada a la interacción entre los ordenadores y el lenguaje natural humano, para **comprender, interpretar y generar** texto o voz. [procesamiento-del-lenguaje-natural](../../../concepts/procesamiento-del-lenguaje-natural.md) Sus tareas se agrupan en **tres bloques** [procesamiento-del-lenguaje-natural](../../../concepts/procesamiento-del-lenguaje-natural.md):

| Bloque | Tareas |
|---|---|
| **Análisis de texto** | tokenización, lematización y stemming, etiquetado gramatical, análisis sintáctico |
| **Comprensión del lenguaje** | extracción de información, análisis de sentimientos, clasificación de texto |
| **Generación de texto** | traducción automática, resumen automático, chatbots |

Casos de uso: búsqueda semántica, asistentes de voz, análisis de reseñas y opiniones en línea, atención al cliente, salud e investigación. [procesamiento-del-lenguaje-natural](../../../concepts/procesamiento-del-lenguaje-natural.md)

**Las tareas centrales**

- **Tokenización**: dividir un texto en unidades más pequeñas, como palabras o frases. [tokenizacion](../../../concepts/tokenizacion.md) ⚠️ Las estrategias trabajan por frase, palabra, carácter o **subpalabra** (BPE, WordPiece, Unigram); las subpalabras equilibran el tamaño del vocabulario y permiten a los LLM manejar palabras fuera del vocabulario. [tokenizacion](../../../concepts/tokenizacion.md)
- **Lematización y stemming**: reducir las palabras a su forma base o raíz. [lematizacion-y-stemming](../../../concepts/lematizacion-y-stemming.md) ⚠️ El **stemming** corta los afijos con reglas heurísticas rápidas y puede producir **no palabras**; la **lematización** usa diccionarios y morfología para devolver el **lema** válido. [lematizacion-y-stemming](../../../concepts/lematizacion-y-stemming.md)
- **Etiquetado gramatical** (POS tagging): asignar etiquetas gramaticales, como sustantivo o verbo, a cada palabra de una frase. [etiquetado-gramatical](../../../concepts/etiquetado-gramatical.md) ⚠️ Resuelve la ambigüedad léxica con modelos basados en reglas, estadísticos (HMM, MEMM) o neuronales, y sustenta el análisis sintáctico, la traducción, el reconocimiento de entidades y la síntesis de voz. [etiquetado-gramatical](../../../concepts/etiquetado-gramatical.md)
- **Análisis de sentimientos**: determinar la **polaridad** emocional (positiva, negativa, neutra) de un texto. [analisis-de-sentimientos](../../../concepts/analisis-de-sentimientos.md) ⚠️ Se extiende al análisis de emociones, al análisis basado en aspectos (ABSA) y a la detección de intenciones. [analisis-de-sentimientos](../../../concepts/analisis-de-sentimientos.md)

Construyamos una pequeña cadena: **tokenizar → extraer la raíz → puntuar el sentimiento**.

### ✍️ Ejercicio 8.1: tokenizador

`tokenize(text)` → lista de tokens de palabras en **minúsculas**: letras (con acentos incluidos) y dígitos; descarta la puntuación y los espacios.

<details><summary>Pista</summary>

Una línea con `re.findall` y el patrón `\w+` sobre `text.lower()`.
</details>

```python
def tokenize(text):
    # your code here
    raise NotImplementedError
```

```python
check_tokenize(tokenize)
```

### ✍️ Ejercicio 8.2: un stemmer de juguete

`stem(word)`: entre los sufijos de `SUFFIXES` (ya cargados), elimina el **más largo** con el que termine la palabra, **siempre que queden al menos 3 letras**; si no, devuelve la palabra sin cambios.

🧭 **Fuera del compendio:** esta lista de sufijos es un juguete deliberadamente tosco, no un stemmer real para español (como Snowball). Su propósito es mostrar la propiedad que describe tu concepto: las raíces pueden no ser palabras reales.

```python
print("SUFFIXES =", SUFFIXES)

def stem(word):
    # your code here
    raise NotImplementedError
```

```python
check_stem(stem)
print({w: stem(w) for w in ["procesamiento", "clasificaciones", "corriendo", "redes"]})
print("Note 'proces', 'clasific', 'corr': stems that are not real words. A lemmatizer would give 'procesar', 'clasificación', 'correr'.")
```

### ✍️ Ejercicio 8.3: sentimiento basado en léxico

`polarity(tokens, lexicon)`: suma la puntuación del léxico de cada token (0 si el token no está en el léxico). Devuelve `"positiva"` si la suma es > 0, `"negativa"` si es < 0, y `"neutra"` si es exactamente 0.

🧭 **Fuera del compendio:** la puntuación por léxico es el método de sentimiento más simple; tus fuentes definen la tarea, no esta técnica.

```python
def polarity(tokens, lexicon):
    # your code here
    raise NotImplementedError
```

```python
check_sentiment(polarity)
```

```python
lexicon = {"bueno": 1, "buena": 1, "excelente": 2, "útil": 1, "encanta": 2,
           "malo": -1, "mala": -1, "terrible": -2, "lento": -1, "decepcionante": -2}
reviews = ["¡Excelente curso, muy útil!",
           "El soporte fue lento y la app terrible.",
           "Llegó el martes.",
           "No es bueno.",                        # ← watch this one
           "Me encanta, aunque el envío fue lento."]
for r in reviews:
    toks = tokenize(r)
    print(f"{polarity(toks, lexicon):9s} | {r}")
```

**"No es bueno" sale *positiva*.** Contar palabras ignora el contexto, como la negación. Capturar el contexto es lo que aportan los modelos de aprendizaje profundo, y en particular los modelos de lenguaje preentrenados, al PLN. [modelo-de-lenguaje-preentrenado](../../../concepts/modelo-de-lenguaje-preentrenado.md)

```python
quiz("pln")
```

---
# 9 · Visión por computadora (computer vision)

La rama de la IA que permite a las máquinas **comprender, interpretar y procesar información visual** del mundo real, para extraer información y tomar decisiones a partir de **imágenes o vídeo**. [vision-por-computadora](../../../concepts/vision-por-computadora.md)

**Tareas principales:** detección de objetos, segmentación de imágenes, reconocimiento y clasificación, seguimiento de objetos, reconocimiento facial y estimación de profundidad. Se apoya en **CNN**, en el **aprendizaje profundo** y en el **procesamiento de imágenes**, como el filtrado y la corrección de color. [vision-por-computadora](../../../concepts/vision-por-computadora.md)

**Casos de uso:** asistencia al conductor en coches (detección de peatones y señales de tráfico, aparcamiento automático), diagnóstico por imagen médica, inspección industrial de calidad, vigilancia de seguridad, y realidad aumentada y virtual. [vision-por-computadora](../../../concepts/vision-por-computadora.md)

| Tarea | Definición | ⚠️ Familias y métodos |
|---|---|---|
| **Detección de objetos** | **identificar y localizar** objetos en una imagen o vídeo [deteccion-de-objetos](../../../concepts/deteccion-de-objetos.md) | de una etapa (YOLO, SSD), de dos etapas (Faster R-CNN), basados en Transformer (DETR); se evalúa con **IoU**, **mAP** y **supresión de no máximos (NMS)** |
| **Segmentación de imágenes** | **dividir la imagen en regiones con significado** para entender su estructura y sus objetos [segmentacion-de-imagenes](../../../concepts/segmentacion-de-imagenes.md) | **semántica** (cada píxel recibe una clase), **de instancia** (cada objeto por separado), **panóptica** (ambas); U-Net, Mask R-CNN, SAM |

### ✍️ Ejercicio 9.1: Intersección sobre la unión

⚠️ Tu concepto nombra el **IoU** como métrica de detección. [deteccion-de-objetos](../../../concepts/deteccion-de-objetos.md) 🧭 **Fuera del compendio:** su fórmula es

$$\text{IoU}(A, B) = \frac{\text{área}(A \cap B)}{\text{área}(A \cup B)} = \frac{\text{inter}}{\text{área}(A) + \text{área}(B) - \text{inter}}$$

Vale 1 para una coincidencia perfecta y 0 sin solapamiento. Una caja predicha suele contar como acierto cuando el IoU ≥ 0.5.

Escribe `iou(a, b)` para cajas `(x1, y1, x2, y2)`, donde `(x1, y1)` es la esquina inferior izquierda y `(x2, y2)` la superior derecha.

```python
def iou(a, b):
    # your code here
    raise NotImplementedError
```

```python
check_iou(iou)
```

```python
import matplotlib.patches as patches

truth = (2, 2, 6, 6)
preds = {"good": (2.5, 2.3, 6.2, 6.4), "shifted": (4, 4, 8, 8), "too big": (0, 0, 9, 9)}
fig, axs = plt.subplots(1, 3, figsize=(11, 3.6))
for ax, (name, p) in zip(axs, preds.items()):
    for box, col, lab in [(truth, "green", "ground truth"), (p, "red", "prediction")]:
        ax.add_patch(patches.Rectangle(box[:2], box[2] - box[0], box[3] - box[1], fill=False, ec=col, lw=2, label=lab))
    v = iou(truth, p)
    ax.set(xlim=(-1, 10), ylim=(-1, 10), title=f"{name}: IoU = {v:.2f} → {'hit' if v >= .5 else 'miss'}"); ax.set_aspect("equal")
axs[0].legend(loc="upper left", fontsize=8); plt.tight_layout(); plt.show()
```

```python
quiz("vision")
```

---
# 10 · Big Data

**Definición.** Conjuntos de datos masivos y diversos, **estructurados y no estructurados**, tan grandes y complejos que **superan las capacidades de los sistemas tradicionales**, junto con el procesamiento, almacenamiento y análisis que **extraen valor** de ellos y **alimentan el aprendizaje de los algoritmos de IA**. [big-data](../../../concepts/big-data.md)

**Origen.** Surgió a finales del siglo XX y principios del XXI, impulsado por la explosión de los datos digitales, los avances de internet, la velocidad de almacenamiento y procesamiento, un cambio hacia nuevas técnicas de análisis, y tecnologías como **Hadoop**, las **bases de datos NoSQL** y **Apache Spark**. El término se popularizó en los **años 2000**. [big-data](../../../concepts/big-data.md)

## 10.1 Las V del Big Data

| V | Significado |
|---|---|
| **Volumen** | la inmensa cantidad de datos generados y almacenados: terabytes, petabytes, exabytes |
| **Velocidad** | la rapidez con que se generan, procesan y deben analizarse los datos, a menudo en **tiempo real** |
| **Variedad** | diversidad de tipos y fuentes: **estructurados** (tablas), **no estructurados** (texto, imágenes, vídeo), **semiestructurados** (XML, JSON) |
| **Veracidad** | fiabilidad y exactitud de los datos |
| **Valor** | la capacidad de extraer información útil para decidir |
| **Variabilidad** | inconsistencia en la estructura y la calidad, o cambio a lo largo del tiempo |

Las tres primeras son las **tres V principales**; veracidad, valor y variabilidad las amplían. [v-del-big-data](../../../concepts/v-del-big-data.md) ⚠️ Doug Laney (Meta Group) introdujo el modelo de tres V en **2001**. [v-del-big-data](../../../concepts/v-del-big-data.md)

## 10.2 Almacenamiento distribuido y MapReduce

El **almacenamiento distribuido** guarda grandes volúmenes de datos en **muchos nodos o servidores** en lugar de en un único sistema de almacenamiento. [almacenamiento-distribuido](../../../concepts/almacenamiento-distribuido.md) **Hadoop** lo implementa con **HDFS**, que reparte los datos entre los nodos de un clúster, **escala añadiendo nodos** y **tolera fallos replicando** los datos en varios nodos. [almacenamiento-distribuido](../../../concepts/almacenamiento-distribuido.md) Servicios en la nube como Amazon S3 y Google Cloud Storage también almacenan grandes conjuntos de datos. [almacenamiento-distribuido](../../../concepts/almacenamiento-distribuido.md)

**MapReduce** es el modelo de programación de Hadoop para el cómputo distribuido sobre datos en HDFS. [mapreduce](../../../concepts/mapreduce.md) ⚠️ Lo publicaron Jeffrey Dean y Sanjay Ghemawat (Google, 2004): el usuario escribe una función **map** que emite **pares clave-valor** intermedios y una función **reduce** que combina los valores de cada clave. [mapreduce](../../../concepts/mapreduce.md)

**Hadoop frente a Spark.** A menudo se usan juntos: Hadoop aporta HDFS y MapReduce; **Spark** aporta un motor de procesamiento **en memoria**, más rápido y flexible. [almacenamiento-distribuido](../../../concepts/almacenamiento-distribuido.md) · [mapreduce](../../../concepts/mapreduce.md) ⚠️ Como los datos se mueven constantemente entre fases, MapReduce encaja mal con los algoritmos **iterativos**, como los de aprendizaje automático, donde Spark es más rápido. [mapreduce](../../../concepts/mapreduce.md)

```
 Bloques HDFS        MAP (en cada nodo)          SHUFFLE (red)                REDUCE
 ┌────────┐         ("datos",1) ("nodo",1)      todos ("datos",·) → reductor 0   ("datos", 812)
 │bloque 0│──nodo0→ ("datos",1) ...        ──┐  todos ("nodo",·)  → reductor 1   ("nodo", 397)
 │bloque 1│──nodo1→ ("spark",1) ...          ├→ todos ("spark",·) → reductor 2   ("spark", 254)
 │  ...   │──nodo2→ ...                    ──┘                                   ...
 └────────┘
```

Tu bóveda tiene un Ejemplo trabajado: [mapreduce_conteo_de_palabras](../../../examples/mapreduce_conteo_de_palabras/mapreduce_conteo_de_palabras.ipynb).

## 10.3 Computación en el borde (edge computing)

Procesar los datos **cerca de donde se generan**, como dispositivos IoT o sensores, para **reducir la latencia y el ancho de banda**. [computacion-en-el-borde](../../../concepts/computacion-en-el-borde.md) ⚠️ **Extiende** la computación en la nube en lugar de reemplazarla: procesa localmente la mayor parte de los datos y envía al centro solo lo necesario; su auge está ligado a la convergencia de **IoT y 5G** (computación de borde multiacceso, MEC). [computacion-en-el-borde](../../../concepts/computacion-en-el-borde.md)

## 10.4 Big Data e IA, retos y casos de uso

- **Se complementan:** el Big Data aporta conjuntos de datos extensos para entrenar modelos de IA más precisos y representativos; la IA automatiza el análisis, predice tendencias a partir de datos históricos y detecta y corrige problemas de calidad de datos. [big-data](../../../concepts/big-data.md)
- ⚠️ **Gestión:** almacenamiento distribuido (data lakes) y motores paralelos como Hadoop y Spark. [big-data](../../../concepts/big-data.md)
- **Retos:** privacidad y seguridad; gobernanza y cumplimiento normativo (p. ej., **RGPD**); escalabilidad y rendimiento; calidad de los datos; costes de infraestructura. [big-data](../../../concepts/big-data.md)
- **Casos de uso:** salud (datos clínicos, seguimiento de brotes), comercio y marketing (recomendaciones, inventario), finanzas (riesgo, fraude, mercados), transporte (rutas, mantenimiento predictivo), ciudades inteligentes, educación (aprendizaje personalizado), industria (mantenimiento predictivo, producción). [big-data](../../../concepts/big-data.md)


### ✍️ Ejercicio 10.1: colocación de bloques al estilo HDFS

Escribe `place_blocks(n_blocks, n_nodes, r)` que devuelva `{block: [r ids de nodo distintos]}` de forma que **no se pierdan datos si fallan cualquier `r − 1` nodos**. Ese es el sentido de la replicación. [almacenamiento-distribuido](../../../concepts/almacenamiento-distribuido.md)

🧭 **Fuera del compendio:** el HDFS real también tiene en cuenta los racks y el uso de disco. Aquí pasa cualquier colocación que sobreviva a los fallos, y el verificador informa de cuántas copias tiene cada nodo.

```python
def place_blocks(n_blocks, n_nodes, r):
    # your code here
    raise NotImplementedError
```

```python
check_replication(place_blocks)
```

### ✍️ Ejercicio 10.2: recuento de palabras con MapReduce

Escribe las dos funciones que entregarías a Hadoop. El framework (`run_mapreduce`) se encarga por ti de dividir en bloques, de la mezcla por clave y de la distribución entre nodos.

- `wc_map(doc)` → lista de `(palabra, 1)`, **un par por aparición**; separa por espacios en blanco. No cuentes dentro de map: eso es trabajo de reduce.
- `wc_reduce(word, values)` → `(palabra, total)`.

```python
def wc_map(doc):
    # your code here
    raise NotImplementedError

def wc_reduce(word, values):
    # your code here
    raise NotImplementedError
```

```python
check_mapreduce(wc_map, wc_reduce)
```

```python
# Your job on a bigger corpus: 20 000 short reviews spread over 8 nodes
rng = np.random.default_rng(2026)
vocab = np.array(["datos", "nodo", "clúster", "spark", "hadoop", "bloque", "réplica", "clave", "valor", "tarea", "disco", "red"])
w = 1 / np.arange(1, len(vocab) + 1); w /= w.sum()                       # a few frequent words, many rare ones
corpus = [" ".join(rng.choice(vocab, size=int(rng.integers(5, 15)), p=w)) for _ in range(20_000)]

counts = run_mapreduce(wc_map, wc_reduce, corpus, n_nodes=8, n_reducers=4, block_size=1000)
top = sorted(counts.items(), key=lambda kv: -kv[1])
plt.figure(figsize=(9, 3)); plt.bar([k for k, _ in top], [v for _, v in top])
plt.title("Word counts computed by your MapReduce job"); plt.xticks(rotation=45); plt.tight_layout(); plt.show()
```

Fíjate en el número de **pares mezclados**: uno por cada palabra del corpus. Cada par cruza la red, y por eso la mezcla es la fase costosa, y por qué un algoritmo iterativo que repite map → mezcla → reduce muchas veces es lento en MapReduce y más rápido en el motor en memoria de Spark. [mapreduce](../../../concepts/mapreduce.md) · [mapreduce_conteo_de_palabras](../../../examples/mapreduce_conteo_de_palabras/mapreduce_conteo_de_palabras.ipynb)

### ✍️ Ejercicio 10.3: el mismo patrón, otro trabajo

Los registros tienen la forma `"Madrid,23.4"`. Usando el mismo framework, calcula la **temperatura máxima por ciudad**.

```python
def temp_map(record):
    # your code here
    raise NotImplementedError

def temp_reduce(city, temps):
    # your code here
    raise NotImplementedError
```

```python
check_mapreduce_max(temp_map, temp_reduce)
```

```python
quiz("big_data")
```

---
# 11 · Gobernanza de datos, ética en la IA y sesgo algorítmico

### Gobernanza de datos (data governance)

Establece las **reglas, directrices y procesos** para el uso, el acceso, el almacenamiento y la gestión de los datos de una organización, con **roles y responsabilidades claros** y un **comité** que supervisa el cumplimiento. [gobernanza-de-datos](../../../concepts/gobernanza-de-datos.md) **La gobernanza fija las reglas; la calidad de los datos asegura** que los datos sean exactos, fiables y útiles. Juntas maximizan el valor de los datos y la confianza en ellos. [gobernanza-de-datos](../../../concepts/gobernanza-de-datos.md) Apoya el cumplimiento de normativas de privacidad como el **RGPD** (Europa) y la **CCPA**. [gobernanza-de-datos](../../../concepts/gobernanza-de-datos.md)

### Ética en la inteligencia artificial (AI ethics)

Las consideraciones, principios y marcos regulatorios que hacen que el desarrollo, el despliegue y el uso de la IA sean **éticos, justos, transparentes y responsables**. [etica-en-la-ia](../../../concepts/etica-en-la-ia.md)

**Retos que aborda:** sesgo algorítmico; transparencia y explicabilidad de las decisiones; privacidad y seguridad de los datos personales; responsabilidad legal y ética de los sistemas autónomos; impacto en el empleo y en la economía. [etica-en-la-ia](../../../concepts/etica-en-la-ia.md)

**Cómo se implementa:** diseño ético desde el inicio; auditorías periódicas y evaluaciones éticas; colaboración interdisciplinar; normativas y marcos éticos. [etica-en-la-ia](../../../concepts/etica-en-la-ia.md)

**En Big Data en concreto:** obtener un **consentimiento** claro y explícito; **informar** de cómo se usan los datos; **anonimizar o seudonimizar** la información identificativa; **cifrar** los datos en reposo y en tránsito; **explicar** cómo funcionan los algoritmos para generar confianza. [etica-en-la-ia](../../../concepts/etica-en-la-ia.md)

### Sesgo algorítmico (algorithmic bias)

Ocurre cuando los datos de entrenamiento de un sistema de IA **reflejan los sesgos inherentes de la sociedad**, produciendo decisiones **discriminatorias, injustas o dañinas** para grupos concretos. [sesgo-algoritmico](../../../concepts/sesgo-algoritmico.md) Combatirlo exige **identificar, mitigar y corregir** los sesgos de los datos y **auditar periódicamente**. [sesgo-algoritmico](../../../concepts/sesgo-algoritmico.md)

### 🧭 Demostración (fuera del compendio): el sesgo que sobrevive a eliminar la columna sensible

Un conjunto de datos sintético de contratación: las decisiones históricas penalizaban al grupo B. El modelo **nunca ve la columna del grupo**, pero el código postal se correlaciona con el grupo. Abajo calculas la **tasa de selección** por grupo, la proporción de cada grupo que el modelo contrataría. La tasa de selección, y la regla de los "cuatro quintos" usada como guía en la demostración, son herramientas generales de auditoría de equidad que no aparecen en tus fuentes.

### ✍️ Ejercicio 11.1: tasa de selección por grupo

`selection_rates(y_pred, group)` → `{grupo: fracción de filas de ese grupo con y_pred == 1}`.

```python
def selection_rates(y_pred, group):
    # your code here
    raise NotImplementedError
```

```python
check_selection_rates(selection_rates)
```

```python
from sklearn.linear_model import LogisticRegression

rng = np.random.default_rng(7)
n = 4000
group = rng.choice(np.array(["A", "B"]), n)
skill = rng.normal(size=n)                                             # same distribution in both groups
postcode = np.where(group == "B", rng.normal(1.0, .5, n), rng.normal(-1.0, .5, n))   # proxy for group
hired_hist = (skill - 0.9 * (group == "B") + rng.normal(0, .5, n) > 0).astype(int)   # biased past decisions

X_audit = np.column_stack([skill, postcode])                           # NOTE: no group column
model = LogisticRegression().fit(X_audit, hired_hist)
pred = model.predict(X_audit)

rates = selection_rates(pred, group)
ratio = min(rates.values()) / max(rates.values())
print("selection rate per group:", {str(k): round(float(v), 3) for k, v in rates.items()})
print(f"ratio lowest/highest = {ratio:.2f}  {'⚠️ below 0.8: flag for audit' if ratio < 0.8 else 'ok'}")
print("weight the model put on postcode:", round(model.coef_[0][1], 2), "(it learned the proxy)")
```

Misma aptitud, resultados desiguales: el modelo heredó el sesgo de las etiquetas históricas a través de una variable indirecta (*proxy*). Este es el punto del curso: el sesgo procede de los **datos de entrenamiento** y debe **identificarse, mitigarse y corregirse**, con **auditorías periódicas**. [sesgo-algoritmico](../../../concepts/sesgo-algoritmico.md) · [etica-en-la-ia](../../../concepts/etica-en-la-ia.md)

```python
quiz("etica")
```

---
# 12 · ¿En qué punto estás?

`progress()` muestra, por tema: cuántos elementos has intentado, tu precisión **al primer intento** (recuerdo real), tu precisión **actual** (tras reintentos) y un estado. Debajo de la tabla lista los **conceptos detrás de tus fallos**, que son las notas que conviene reabrir en Obsidian.

```python
progress()
```

## 🎓 Examen final

Veinte preguntas de **todos** los temas (al menos una por tema), sin retroalimentación hasta que pulses **Calificar examen**. Las preguntas que fallaste o que nunca viste aparecen con más frecuencia, así que cada nueva ejecución apunta a tus lagunas. Vuelve a ejecutar la celda para un examen nuevo; pasa `seed=` para repetir uno, `n=` para cambiar su longitud, o `topics=["big_data", "etica"]` para centrarlo.

Una rutina sugerida: ejecuta `exam()` ahora, repasa los conceptos que lista `progress()`, y luego vuelve a ejecutar `exam()` mañana y en unos días. Repasar espaciado es lo que hace que se quede.

```python
exam(n=20)
```

```python
progress()
```

---
## 🧭 Fuera del compendio: lo que añade esta guía

Estas partes **no** vienen de tus fuentes. Son conocimiento general usado para hacer funcionar los ejercicios; trátalas como tales:

- **Metodología:** ajustar el escalador solo con la partición de entrenamiento (§3); mezclar las filas antes de k-fold (§4).
- **Demostraciones sintéticas:** los datos de precios de viviendas (§3), el escenario de deriva de datos (§4), el mundo de cuadrícula para Q-learning (§6), el léxico de reseñas (§8), los corpus de MapReduce (§10) y el conjunto de datos de contratación (§11).
- **Convenciones:** la regla de estado terminal `target = r` en Q-learning (§6); paso 1, sin relleno y sin inversión del núcleo en `conv2d` (§7); coordenadas de las cajas y la fórmula de IoU, con el umbral de acierto 0.5 (§9); la lista de sufijos de juguete del stemmer (§8); colocación de réplicas por turno rotatorio (§10).
- **Herramientas de equidad:** tasa de selección por grupo, la proporción de los cuatro quintos y las variables indirectas (§11).

Todo lo demás está citado a un concepto. Las afirmaciones marcadas con ⚠️ proceden de fuentes externas que el propio concepto señala; están en tu bóveda pero no en tu material del curso.
