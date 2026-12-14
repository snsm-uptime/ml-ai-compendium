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
    display_name: Python (.venv)
    language: python
    name: jupymd-.venv-57ea744850
---

# PCA desde cero con autovectores

**Conceptos**

Análisis de componentes principales (analisis-de-componentes-principales)
Varianza explicada (varianza-explicada)
Vector propio (vector-propio)

**Fuentes**

- `sources/algebra-lineal/assets/apuntes.pdf`, páginas 15 y 16
- `sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb`, celdas 70 a 83
- `sources/algebra-lineal/assets/nb2.ipynb`, celdas 7 a 18

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.datasets import load_wine
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(13)
```

## Datos y estandarización

Usamos el dataset de vinos de scikit-learn: 178 muestras, 13 medidas químicas y 3 cultivares. PCA es sensible a la escala, así que primero estandarizamos cada columna a media 0 y desviación 1.

```python jupyter={"is_executing": false}
data = load_wine()
X, y = data.data, data.target
X_std = StandardScaler().fit_transform(X)
print("shape:", X.shape)
print("means ~0:", np.allclose(X_std.mean(axis=0), 0), "| stds ~1:", np.allclose(X_std.std(axis=0), 1))
```

## Covarianza y autovectores

Los vectores propios de la matriz de covarianza son las direcciones de máxima varianza (las componentes principales), y sus valores propios la varianza a lo largo de cada una. Como la covarianza es simétrica usamos `np.linalg.eigh` y ordenamos de mayor a menor.

```python
cov = np.cov(X_std, rowvar=False)
eigvals, eigvecs = np.linalg.eigh(cov)
order = np.argsort(eigvals)[::-1]
eigvals, eigvecs = eigvals[order], eigvecs[:, order]

v1 = eigvecs[:, 0]
print("cov v1 == lambda1 v1 ?", np.allclose(cov @ v1, eigvals[0] * v1))
print("components orthonormal ?", np.allclose(eigvecs.T @ eigvecs, np.eye(len(eigvals))))
```

## Varianza explicada y scree plot

La varianza explicada de cada componente es $\lambda_i / \sum_j \lambda_j$. El número de componentes a conservar es el menor $k$ cuya varianza acumulada alcanza el 95 %.

```python
ratio = eigvals / eigvals.sum()
cumulative = np.cumsum(ratio)
table = pd.DataFrame({"eigenvalue": eigvals, "explained": ratio, "cumulative": cumulative},
                     index=[f"PC{i+1}" for i in range(len(eigvals))])
print(table.round(3).to_string())
k95 = int(np.argmax(cumulative >= 0.95) + 1)
print("components for 95%:", k95)

fig, ax = plt.subplots(figsize=(7, 3.5))
ax.bar(range(1, len(ratio) + 1), ratio, label="explained")
ax.plot(range(1, len(ratio) + 1), cumulative, "o-", color="tab:red", label="cumulative")
ax.axhline(0.95, ls="--", color="gray"); ax.axvline(k95, ls=":", color="gray")
ax.set_xlabel("component"); ax.set_ylabel("variance ratio"); ax.legend()
plt.show()
```

## Proyección y comprobación con scikit-learn

Proyectamos $X_{std}$ sobre las dos primeras componentes y coloreamos por cultivar. La varianza explicada coincide con la de `sklearn.decomposition.PCA`.

```python
Z = X_std @ eigvecs[:, :2]
print("matches sklearn ratios:", np.allclose(PCA().fit(X_std).explained_variance_ratio_, ratio))

plt.figure(figsize=(6, 4.5))
sc = plt.scatter(Z[:, 0], Z[:, 1], c=y, cmap="viridis", edgecolor="k", s=25)
plt.legend(*sc.legend_elements(), title="cultivar")
plt.xlabel(f"PC1 ({ratio[0]:.0%})"); plt.ylabel(f"PC2 ({ratio[1]:.0%})")
plt.show()
```

## Resumen

- **Vector propio**: los vectores propios de la covarianza cumplieron $\Sigma v = \lambda v$, formaron una base ortonormal y dieron las direcciones de proyección.
- **Varianza explicada**: la tabla y el scree plot mostraron cuánto aporta cada componente y fijaron el $k$ que alcanza el 95 %.
- **Análisis de componentes principales**: la proyección sobre dos componentes separó en buena medida los tres cultivares, y los resultados coincidieron con scikit-learn.
