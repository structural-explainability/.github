"""Score the recorded guesses against the real arrows, and measure luck."""

import csv, sys, tomllib
from collections import defaultdict
from pathlib import Path
import numpy as np
from guess import load, scores
from measures import ap, auc, top

folder = Path(sys.argv[2])
kit = "se-theory-reference-kit"
names, days, C, M, first = load(sys.argv[1])
keep = [i for i, n in enumerate(names) if n != kit]
T = [names[i] for i in keep]
n = len(T)
truth = np.zeros((n, n), bool)
for d, name in enumerate(T):
    for r in tomllib.loads(
        (folder / name / "lakefile.toml").read_text(encoding="utf-8")
    ).get("require", []):
        if r["name"] in T:
            truth[T.index(r["name"]), d] = True
reach = truth.copy()
for _ in range(n):
    reach |= (reach.astype(int) @ truth.astype(int)) > 0
off = ~np.eye(n, dtype=bool)
y, z = truth[off], reach[off]
G = defaultdict(dict)
for r in csv.DictReader(open("guesses.csv", encoding="utf-8")):
    G[r["method"]][r["upstream"], r["downstream"]] = float(r["score"])
A = {k: np.array([[g.get((u, d), np.nan) for d in T] for u in T]) for k, g in G.items()}
rng = np.random.default_rng(20261229)
N = 5000
print(
    f"{n} theories, {y.sum()} direct arrows, {z.sum()} including indirect, {len(y)} possible; chance hits in top {y.sum()}: {y.sum() ** 2 / len(y):.1f}"
)
print("method      hits  AUC   AP   p(labels) | AUC with indirect arrows")
for k, a in A.items():
    s = a[off]
    real = ap(s, y)
    null = [
        ap(s, truth[np.ix_(p, p)][off]) for p in (rng.permutation(n) for _ in range(N))
    ]
    print(
        f"{k:10} {top(s, y):3}/{y.sum()}  {auc(s, y):.2f}  {real:.2f}  {(1 + sum(x >= real for x in null)) / (N + 1):.4f}    | {auc(s, z):.2f}"
    )
print("\nDo the days matter? Shuffle the days of the commits, keep everything else.")
obs = {k: ap(A[k][off], y) for k in ("same_day", "same_day+", "explained")}
null = {k: [] for k in obs}
for _ in range(1000):
    o = scores(C, M[:, rng.permutation(M.shape[1])], first)
    for k in obs:
        null[k].append(ap(o[k][np.ix_(keep, keep)][off], y))
for k in obs:
    print(
        f"{k:10} AP {obs[k]:.2f}, shuffled days {np.mean(null[k]):.2f}, p = {(1 + sum(x >= obs[k] for x in null[k])) / 1001:.3f}"
    )
print("\nDirection only: of the real arrows, how many point the right way?")
for k, a in A.items():
    if k != "same_day+":
        print(
            f"{k:10} {sum(a[u, d] > a[d, u] for u, d in zip(*np.where(truth)))}/{y.sum()}"
        )
s = np.where(off, A["same_day+"], -9)
best = sorted(
    (
        (
            s[u, d],
            T[u][10:],
            T[d][10:],
            "DIRECT" if truth[u, d] else "indirect" if reach[u, d] else "no",
        )
        for u in range(n)
        for d in range(n)
        if u != d
    ),
    reverse=True,
)[:15]
print("\nTop 15, same_day+:")
[print(f"  {b} -> {c}: {t}") for _, b, c, t in best]
print(
    "\nPer day, how many theories had commits:",
    dict(zip([d[5:] for d in days], (M[keep] > 0).sum(0).tolist())),
)
