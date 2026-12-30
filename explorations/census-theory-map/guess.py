"""Guess theory dependency arrows from census data alone. Reads no dependency file.

A guess (U, D) means: D depends on U. Higher score = more confident.
Fixed before scoring:
  volume     total clones of U minus total clones of D        (ignores days)
  age        D's first commit minus U's first commit, in days (ignores same-day activity)
  same_day   correlation, over days, of clones of U with commits of D
  same_day+  same_day, only where U has more clones than D    (direction from volume)
  explained  nonnegative fit: clones of U = sum of weights x commits of each repository
"""
import csv, sqlite3, sys
from datetime import datetime
import numpy as np
from scipy.optimize import nnls

def load(db):
    c = sqlite3.connect(db); q = lambda s, *a: c.execute(s, a).fetchall()
    repos = q("select github_id,name from repositories where owner_login='structural-explainability' and name like 'se-theory-%' order by name")
    clones, commits, first = {}, {}, {}
    for i, n in repos:
        clones[n] = {a[:10]: b for a, b in q("select o.traffic_at,o.count from traffic_observations o join traffic_collection_results t on t.id=o.traffic_result_id where t.run_id=6 and t.kind='clones' and t.repository_id=?", i)}
        commits[n] = dict(q("select substr(committed_at,1,10),count(*) from maintainer_commits where repository_id=? group by 1", i))
        first[n] = datetime.fromisoformat(q("select min(committed_at) from maintainer_commits where repository_id=?", i)[0][0])
    names = [n for _, n in repos]
    days = sorted(set.union(*(set(clones[n]) for n in names)))
    C = np.array([[clones[n].get(d, 0) for d in days] for n in names], float)
    M = np.array([[commits[n].get(d, 0) for d in days] for n in names], float)
    return names, days, C, M, [first[n] for n in names]

def corr(a, b):
    return 0.0 if a.std() == 0 or b.std() == 0 else float(np.corrcoef(a, b)[0, 1])

def scores(C, M, first):
    n = len(C); total = C.sum(1); out = {k: np.full((n, n), np.nan) for k in ("volume", "age", "same_day", "same_day+", "explained")}
    X = np.vstack([M, np.ones(M.shape[1])]).T
    W = np.array([nnls(X, C[u])[0][:n] for u in range(n)])
    for u in range(n):
        for d in range(n):
            if u == d: continue
            s = corr(C[u], M[d])
            out["volume"][u, d] = total[u] - total[d]
            out["age"][u, d] = (first[d] - first[u]).total_seconds() / 86400
            out["same_day"][u, d] = s
            out["same_day+"][u, d] = s if total[u] > total[d] else s - 2
            out["explained"][u, d] = W[u, d]
    return out

if __name__ == "__main__":
    names, days, C, M, first = load(sys.argv[1])
    out = scores(C, M, first)
    with open("guesses.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f); w.writerow(["method", "upstream", "downstream", "score"])
        for k, A in out.items():
            for u in range(len(names)):
                for d in range(len(names)):
                    if u != d: w.writerow([k, names[u], names[d], f"{A[u, d]:.6f}"])
    print(days[0], days[-1], len(days), "days;", "commit days per repo", [(n[10:], int((m > 0).sum())) for n, m in zip(names, M)])
    for k, A in out.items():
        idx = sorted(((A[u, d], names[u][10:], names[d][10:]) for u in range(len(names)) for d in range(len(names)) if u != d), reverse=True)[:8]
        print(k, "|", "; ".join(f"{b}<-{c}" for _, b, c in idx))
