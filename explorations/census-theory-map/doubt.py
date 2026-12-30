"""Later checks, chosen after seeing the first score. They try to explain the result away."""

import sqlite3, sys, tomllib
from pathlib import Path
import numpy as np
from guess import load, corr
from measures import auc, ap, top

names, days, C, M, first = load(sys.argv[1])
root = Path(sys.argv[2])
keep = [i for i, n in enumerate(names) if n != "se-theory-reference-kit"]
T = [names[i] for i in keep]
C, M = C[keep], M[keep]
n = len(T)


def reqs(p):
    return {
        r["name"]
        for r in tomllib.loads(p.read_text(encoding="utf-8")).get("require", [])
    }


truth = np.array(
    [[u in reqs(root / "se-theory" / d / "lakefile.toml") for d in T] for u in T]
)
off = ~np.eye(n, dtype=bool)
y = truth[off]


def plus(C, M):
    t = C.sum(1)
    return np.array(
        [
            [corr(C[u], M[d]) - (0 if t[u] > t[d] else 2) for d in range(len(M))]
            for u in range(len(C))
        ]
    )


rng = np.random.default_rng(7)
real = plus(C, M)[off]
print("A) Same clones, but the commits belong to a random theory")
null = [
    (ap(s, y), top(s, y))
    for s in (plus(C, M[rng.permutation(n)])[off] for _ in range(5000))
]
print(
    f"   real AP {ap(real, y):.2f}, {top(real, y)} hits; swapped AP {np.mean([a for a, _ in null]):.2f}, {np.mean([h for _, h in null]):.1f} hits; p = {(1 + sum(a >= ap(real, y) for a, _ in null)) / 5001:.4f}"
)
print("B) Ignore which theory committed: use everybody's commits")
fleet = plus(C, np.repeat(M.sum(0)[None], n, 0))[off]
print(f"   AP {ap(fleet, y):.2f}, {top(fleet, y)} hits, AUC {auc(fleet, y):.2f}")
print("C) Leave out one day at a time")
print(
    "  ",
    {
        days[j][5:]: top(plus(np.delete(C, j, 1), np.delete(M, j, 1))[off], y)
        for j in range(len(days))
    },
)
print("D) New repositories, method unchanged")
c = sqlite3.connect(sys.argv[1])
known = {
    r[1]: r[0]
    for r in c.execute(
        "select github_id,name from repositories where owner_login in ('structural-explainability','mathlib-mini')"
    )
}
lakes = {p.parent.name: p for p in root.glob("*/*/lakefile.toml")} | {
    p.parent.name: p for p in root.glob("*/lakefile.toml")
}
D = sorted(
    k for k in lakes if k in known and k not in T and k != "se-theory-reference-kit"
)
rows = []
for d in D:
    m = dict(
        c.execute(
            "select substr(committed_at,1,10),count(*) from maintainer_commits where repository_id=? group by 1",
            (known[d],),
        ).fetchall()
    )
    v = np.array([m.get(x, 0) for x in days], float)
    r = reqs(lakes[d]) & set(T)
    if r and v.sum():
        rows.append((d, v, r))
sc = np.array([[corr(C[u], v) for u in range(n)] for _, v, _ in rows])
tr = np.array([[t in r for t in T] for _, _, r in rows])
vol = np.tile(C.sum(1), (len(rows), 1)).astype(float)
s, yy = sc.ravel(), tr.ravel()
print(
    f"   {len(rows)} of {len(D)} repositories have commits in the window and a theory dependency; {yy.sum()} arrows of {yy.size}; chance {yy.sum() ** 2 / yy.size:.1f}"
)
print(
    f"   same_day {top(s, yy)} hits AUC {auc(s, yy):.2f} AP {ap(s, yy):.2f} | clones only {top(vol.ravel(), yy)} hits AUC {auc(vol.ravel(), yy):.2f} AP {ap(vol.ravel(), yy):.2f}"
)
nul = [ap(sc[rng.permutation(len(rows))].ravel(), yy) for _ in range(5000)]
print(
    f"   commits swapped between repositories: AP {np.mean(nul):.2f}, p = {(1 + sum(x >= ap(s, yy) for x in nul)) / 5001:.3f}"
)
for (d, v, r), row in zip(rows, sc):
    print(
        "   ",
        d[3:],
        int((v > 0).sum()),
        "days | guess",
        [T[i][10:] for i in np.argsort(-row)[: len(r)]],
        "| real",
        sorted(x[10:] for x in r),
    )
