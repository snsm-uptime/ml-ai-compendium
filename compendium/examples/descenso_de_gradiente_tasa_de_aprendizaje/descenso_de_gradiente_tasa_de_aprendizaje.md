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

# Descenso de gradiente y tasa de aprendizaje

**Conceptos**

Descenso de gradiente (descenso-de-gradiente)
Tasa de aprendizaje (tasa-de-aprendizaje)
Extremo local (extremo-local)
Función objetivo (funcion-objetivo)

**Fuentes**

- `sources/calculo-optimizacion/assets/apuntes.pdf`, página 9
- `sources/calculo-optimizacion/assets/nb1.ipynb`, celdas 62, 63, 67, 68, 73 y 74

```python jupyter={"is_executing": false}
import numpy as np
import matplotlib.pyplot as plt

rng = np.random.default_rng(42)
```

## Un descenso de gradiente genérico

Desde $x_0$ se repite $x_{k+1} = x_k - \alpha \nabla f(x_k)$ hasta que el paso $\lVert x_{k+1} - x_k\rVert$ es menor que una tolerancia o se agota el número máximo de iteraciones. La función sirve igual para una o varias variables.

```python jupyter={"is_executing": false}
def gradient_descent(grad, x0, alpha, tol=1e-8, max_iter=500):
    x = np.atleast_1d(np.asarray(x0, dtype=float))
    path = [x.copy()]
    for _ in range(max_iter):
        x_new = x - alpha * grad(x)
        path.append(x_new.copy())
        if np.linalg.norm(x_new - x) < tol or not np.all(np.isfinite(x_new)):
            break
        x = x_new
    return np.array(path)
```

## Una variable: tres tasas de aprendizaje

La función objetivo $f(x) = (x + 1)^2 + 3$ tiene su mínimo en $x = -1$. Como $f''(x) = 2$, el descenso converge si $0 < \alpha < 1$: con $\alpha$ pequeña avanza despacio, con una adecuada llega en pocos pasos y con $\alpha > 1$ cada paso sobrepasa el mínimo y se aleja.

```python jupyter={"is_executing": false}
f1 = lambda x: (x + 1) ** 2 + 3
g1 = lambda x: 2 * (x + 1)
x_start = 4.0
rates = {"too small (0.02)": 0.02, "good (0.4)": 0.4, "too large (1.05)": 1.05}

fig, axes = plt.subplots(1, 3, figsize=(15, 4), sharey=True)
xs = np.linspace(-8, 6, 300)
for ax, (label, alpha) in zip(axes, rates.items()):
    path = gradient_descent(g1, x_start, alpha, max_iter=25)[:, 0]
    ax.plot(xs, f1(xs), "k", lw=1)
    ax.plot(path, f1(path), "o-", ms=4)
    ax.set_title(f"α {label}: {len(path) - 1} steps, x = {path[-1]:.3f}")
    ax.set_ylim(0, 60); ax.set_xlabel("x")
plt.tight_layout(); plt.show()
```

## Cuántas iteraciones hacen falta

Con la tolerancia fija, el número de iteraciones hasta parar cambia mucho con $\alpha$; por encima de 1 el método no converge.

```python jupyter={"is_executing": false}
for alpha in [0.01, 0.05, 0.2, 0.5, 0.9, 0.99, 1.01]:
    path = gradient_descent(g1, x_start, alpha, max_iter=2000)[:, 0]
    status = "converged" if abs(path[-1] + 1) < 1e-5 else "did not converge"
    print(f"alpha = {alpha:<5} iterations = {len(path) - 1:<5} final x = {path[-1]:.4g}  ({status})")
```

## Dos variables: la trayectoria sobre las curvas de nivel

Con $f(x, y) = x^2 + 4y^2$ cada paso sigue $-\nabla f$, que es perpendicular a la curva de nivel por la que pasa. Como la función es más empinada en $y$, esa coordenada se corrige antes.

```python jupyter={"is_executing": false}
f2 = lambda p: p[0] ** 2 + 4 * p[1] ** 2
g2 = lambda p: np.array([2 * p[0], 8 * p[1]])
path2 = gradient_descent(g2, [-3.0, 1.5], alpha=0.1)

X, Y = np.meshgrid(np.linspace(-3.5, 3.5, 200), np.linspace(-2, 2, 200))
plt.figure(figsize=(7, 4.5))
plt.contour(X, Y, X**2 + 4 * Y**2, levels=20, cmap="viridis")
plt.plot(path2[:, 0], path2[:, 1], "r.-")
plt.gca().set_aspect("equal")
plt.title(f"Gradient descent on x² + 4y² ({len(path2) - 1} steps)")
plt.show()
print("final point:", path2[-1].round(6), "| f =", f2(path2[-1]))
```

## El punto de partida decide el mínimo local

$f(x) = x^4 - 4x^2 + x$ tiene dos pozos de distinta profundidad. El descenso de gradiente solo usa información local: según dónde empiece cae en uno u otro, y solo uno es el mínimo global.

```python
f3 = lambda x: x**4 - 4 * x**2 + x
g3 = lambda x: 4 * x**3 - 8 * x + 1
xs = np.linspace(-2.3, 2.3, 400)
plt.plot(xs, f3(xs), "k")
for x0 in rng.uniform(-2.2, 2.2, size=8).round(2):
    path = gradient_descent(g3, x0, alpha=0.02)[:, 0]
    plt.plot(path, f3(path), ".-", alpha=0.6)
    print(f"start {x0:+.2f} -> x* = {path[-1]:+.4f}, f(x*) = {f3(path[-1]):+.4f}")
plt.title("Two wells: the start decides the minimum"); plt.xlabel("x")
plt.show()
```

## Resumen

- **Descenso de gradiente**: la misma función con criterio de parada resuelve problemas de una y dos variables, y en el plano la trayectoria cruza las curvas de nivel en perpendicular.
- **Tasa de aprendizaje**: con $\alpha = 0.02$ se avanza despacio, con $\alpha = 0.4$ se llega en pocos pasos y con $\alpha > 1$ la trayectoria oscila y diverge.
- **Extremo local**: en la función de dos pozos los arranques a la izquierda acaban en el mínimo más profundo y los de la derecha en un mínimo solo local.
- **Función objetivo**: en todos los casos el algoritmo solo necesita $f$ y su gradiente; cambiar la función objetivo no cambia el método.
