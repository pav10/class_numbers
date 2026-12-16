"""Stage B: identities involving conductor q (prime != 3) as well as 3-power conductors.
Features: N(D f^2), N(D' f^2), N(D q^2 f^2), N(D' q^2 f^2), f | 9."""
import sys
from ntab import *
from collections import defaultdict, Counter
import sympy as sp
N = NTab()
F = [1, 3, 9]
def kron(a, q):
    return sp.jacobi_symbol(a % q, q) if a % q else 0
def feats(D, q):
    Ds = mirror(D)
    return ([N(D*f*f) for f in F] + [N(Ds*f*f) for f in F] +
            [N(D*q*q*f*f) for f in F] + [N(Ds*q*q*f*f) for f in F])
names = ([f"N(D·{f*f})" for f in F] + [f"N(D'·{f*f})" for f in F] +
         [f"N(Dq²·{f*f})" for f in F] + [f"N(D'q²·{f*f})" for f in F])
def nullspace(pats):
    M = sp.Matrix([list(p) + [1] for p in pats])
    out = []
    for v in M.nullspace():
        v = v * sp.ilcm(*[x.q for x in v]); g = sp.igcd(*[int(x) for x in v]); v = v / g
        out.append([int(x) for x in v])
    return out
def fmt(v):
    return " ".join(f"{c:+d}·{n}" for c, n in zip(v, names + ['1']) if c) + " = 0"
for q in map(int, sys.argv[1:]):
    rows = defaultdict(Counter)
    lim = N.B // (81 * 3 * q * q)
    for a in range(2, lim + 1):
        for D in (a, -a):
            if D == -3 or not is_fund(D) or D % q == 0: continue
            c = ('+' if D > 0 else '-', '3|D' if D % 3 == 0 else '3∤D', f"(D/q)={kron(D,q)}", f"(D'/q)={kron(mirror(D),q)}")
            rows[c][tuple(feats(D, q))] += 1
    print(f"===== q = {q} (q mod 3 = {q%3}), |D| <= {lim}")
    for c in sorted(rows):
        pats = list(rows[c])
        print(c, "#fields", sum(rows[c].values()), "#patterns", len(pats))
        for v in nullspace(pats):
            if sum(1 for x in v if x) > 1 or True: print("    ", fmt(v))
