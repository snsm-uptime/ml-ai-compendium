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

# Bagging frente a boosting

**Conceptos**

Métodos de ensamble (metodos-de-ensamble)
Bagging (bagging)
Boosting (boosting)
Gradient Boosting (gradient-boosting)

**Fuentes**

- `sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb`, celdas 58, 59, 60 y 61
- `sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf`, página 8
- `sources/machine-learning/resumen-completo.md#Boosting y stacking`

```python
import numpy as np
import matplotlib.pyplot as plt
from sklearn.datasets import load_wine
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier
from sklearn.ensemble import RandomForestClassifier, BaggingClassifier, GradientBoostingClassifier
from sklearn.metrics import log_loss

rng = np.random.default_rng(47)
SEED = 47
```

## Datos

Usamos el dataset de vinos de scikit-learn: 178 vinos de tres cultivares descritos por 13 medidas químicas. Reservamos un 35 % estratificado para test.

```python
X, y = load_wine(return_X_y=True)
X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.35, random_state=SEED, stratify=y)
print(X_tr.shape, X_te.shape, np.bincount(y_tr))
```

## Un árbol frente a tres ensambles

Un **método de ensamble** combina varios modelos para mejorar el rendimiento de uno solo. El **bagging** entrena árboles independientes en paralelo sobre muestras bootstrap y vota (`BaggingClassifier`, y su variante con variables aleatorias, `RandomForestClassifier`). El **boosting** los entrena en serie, y **Gradient Boosting** ajusta cada árbol nuevo a los errores (gradientes de la pérdida) del conjunto anterior.

```python
models = {
    "single tree": DecisionTreeClassifier(random_state=SEED),
    "bagging (trees)": BaggingClassifier(DecisionTreeClassifier(), n_estimators=200, random_state=SEED),
    "random forest": RandomForestClassifier(n_estimators=200, random_state=SEED),
    "gradient boosting": GradientBoostingClassifier(n_estimators=200, learning_rate=0.1, max_depth=2, random_state=SEED),
}
scores = {}
for name, m in models.items():
    m.fit(X_tr, y_tr)
    scores[name] = m.score(X_te, y_te)
    print(f"{name:<18} test accuracy = {scores[name]:.4f}")

plt.figure(figsize=(7, 3.5))
plt.bar(list(scores), list(scores.values()), color=["#9e9e9e", "#6baed6", "#3182bd", "#fd8d3c"], edgecolor="black")
plt.ylim(0.7, 1.01); plt.ylabel("test accuracy"); plt.title("Tree vs ensembles (wine)")
plt.tight_layout(); plt.show()
```

## El error del boosting baja iteración a iteración

`staged_predict_proba` devuelve las predicciones tras cada árbol añadido. Seguimos la pérdida logarítmica de entrenamiento y de test: la de entrenamiento baja sin parar, porque cada árbol corrige lo que quedaba mal; la de test baja y luego se estabiliza o vuelve a subir.

```python
gb = models["gradient boosting"]
train_loss = [log_loss(y_tr, p) for p in gb.staged_predict_proba(X_tr)]
test_loss = [log_loss(y_te, p) for p in gb.staged_predict_proba(X_te)]
plt.figure(figsize=(7, 4))
plt.plot(train_loss, label="train log loss")
plt.plot(test_loss, label="test log loss")
plt.xlabel("boosting iteration"); plt.ylabel("log loss"); plt.legend(); plt.title("Gradient Boosting, learning_rate=0.1")
plt.show()
print("best test iteration:", int(np.argmin(test_loss)) + 1, "| min test log loss:", round(min(test_loss), 4))
```

## Sensibilidad a `learning_rate`

La tasa de aprendizaje escala la contribución de cada árbol. Con una tasa pequeña hacen falta muchas más iteraciones; con una grande, el error de test baja rápido pero puede empeorar después. El bagging no tiene este hiperparámetro: sus árboles no dependen unos de otros.

```python
plt.figure(figsize=(7, 4))
for lr in [0.01, 0.1, 0.5, 1.0]:
    m = GradientBoostingClassifier(n_estimators=200, learning_rate=lr, max_depth=2, random_state=SEED).fit(X_tr, y_tr)
    loss = [log_loss(y_te, p) for p in m.staged_predict_proba(X_te)]
    plt.plot(loss, label=f"lr={lr}")
    print(f"learning_rate={lr:<5} final test acc={m.score(X_te, y_te):.4f}  min test log loss={min(loss):.4f} at iter {int(np.argmin(loss)) + 1}")
plt.xlabel("boosting iteration"); plt.ylabel("test log loss"); plt.legend(); plt.title("Effect of learning_rate")
plt.show()
```

## Resumen

- **Métodos de ensamble**: los tres ensambles igualan o superan la accuracy de test del árbol único sobre los mismos datos.
- **Bagging**: promediar 200 árboles entrenados sobre muestras bootstrap reduce la variabilidad del árbol único; Random Forest añade la selección aleatoria de variables.
- **Boosting**: entrenar en serie hace que la pérdida de entrenamiento baje en cada iteración, mientras que la de test toca un mínimo y se estabiliza.
- **Gradient Boosting**: su resultado depende de `learning_rate`; tasas pequeñas necesitan más iteraciones y tasas grandes alcanzan el mínimo antes pero son más inestables.
