"""Stage A: all linear identities among N(D f^2), N(D* f^2), f | 9, with D fundamental, D* = mirror.
Classes: sign(D), 3|D, and residue info."""
from ntab import *
from collections import defaultdict, Counter
import sympy as sp
N = NTab()
F = [1, 3, 9]
def feats(D):
    Ds = mirror(D)
    return [N(D*f*f) for f in F] + [N(Ds*f*f) for f in F]
names = [f"N(D*{f*f})" for f in F] + [f"N(D'*{f*f})" for f in F]
def cls(D):
    s = '+' if D > 0 else '-'
    if D % 3: return (s, '3∤D', f"D≡{D%9} mod 9")
    return (s, '3|D', f"D/3≡{(D//3)%9} mod 9")
rows = defaultdict(Counter)
lim = N.B // (81 * 3)
for a in range(2, lim + 1):
    for D in (a, -a):
        if D == -3 or not is_fund(D): continue
        rows[cls(D)][tuple(feats(D))] += 1
def nullspace(pats):
    M = sp.Matrix([list(p) + [1] for p in pats])
    ns = M.nullspace()
    out = []
    for v in ns:
        v = v * sp.ilcm(*[x.q for x in v]); g = sp.igcd(*[int(x) for x in v]); v = v / g
        out.append([int(x) for x in v])
    return out
def fmt(v):
    terms = [f"{c:+d}·{n}" for c, n in zip(v, names + ['1']) if c]
    return " ".join(terms) + " = 0"
for c in sorted(rows):
    pats = list(rows[c])
    print(c, "#fields", sum(rows[c].values()), "#distinct patterns", len(pats))
    for v in nullspace(pats): print("    ", fmt(v))
