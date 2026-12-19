# -*- coding: utf-8 -*-
"""Small exact statistics for the case sets (no dependencies). Protocol: eval/baseline/README.md, «Thủ tục v2»."""
from collections import Counter
from math import comb, sqrt


def wilson(k, n, z=1.959964):
    """95% Wilson interval for k successes in n trials, as (low, high); (0, 1) when n == 0."""
    if n == 0:
        return 0.0, 1.0
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)


def mcnemar_exact(b, c):
    """Two-sided exact McNemar p-value; b, c = discordant counts (A right B wrong, A wrong B right)."""
    n = b + c
    if n == 0:
        return 1.0
    tail = sum(comb(n, i) for i in range(min(b, c) + 1)) / 2 ** n
    return min(1.0, 2 * tail)


def cohen_kappa(a, b):
    """Cohen's kappa of two equal-length label lists; None when undefined (expected agreement 1)."""
    if len(a) != len(b) or not a:
        raise ValueError("cohen_kappa: lists must be non-empty and the same length")
    n = len(a)
    po = sum(x == y for x, y in zip(a, b)) / n
    ca, cb = Counter(a), Counter(b)
    pe = sum(ca[k] * cb[k] for k in ca) / (n * n)
    return None if pe == 1 else (po - pe) / (1 - pe)


def fleiss_kappa(rows):
    """Fleiss' kappa; rows = one list of labels per item, every row the same number of raters (>= 2)."""
    m = {len(r) for r in rows}
    if len(m) != 1 or min(m) < 2 or not rows:
        raise ValueError("fleiss_kappa: every item needs the same number (>= 2) of ratings")
    m = m.pop()
    n = len(rows)
    tot = Counter()
    pi = 0.0
    for r in rows:
        c = Counter(r)
        tot.update(c)
        pi += (sum(v * v for v in c.values()) - m) / (m * (m - 1))
    pbar = pi / n
    pe = sum((v / (n * m)) ** 2 for v in tot.values())
    return None if pe == 1 else (pbar - pe) / (1 - pe)


def majority(labels):
    """Label given by more than half of the runs, else None (no majority is scored wrong)."""
    c = Counter(labels).most_common(1)
    return c[0][0] if c and c[0][1] * 2 > len(labels) else None


def fmt(k, n):
    """'k/n = p% [lo–hi]' with the Wilson interval."""
    if n == 0:
        return "0/0"
    lo, hi = wilson(k, n)
    return "%d/%d = %.0f%% [%.0f–%.0f]" % (k, n, 100 * k / n, 100 * lo, 100 * hi)
