"""Measures shared by score.py and doubt.py."""

import numpy as np


def auc(s, y):
    p, n = s[y], s[~y]
    return ((p[:, None] > n).sum() + 0.5 * (p[:, None] == n).sum()) / (len(p) * len(n))


def ap(s, y):
    o = np.argsort(-s, kind="stable")
    h = y[o]
    return (np.cumsum(h) / np.arange(1, len(h) + 1))[h].mean()


def top(s, y):
    return int(y[np.argsort(-s, kind="stable")][: y.sum()].sum())
