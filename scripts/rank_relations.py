"""Linear relations among 3-ranks of (minus parts of) ray class groups, read off from field counts.
For E in {D, D'} and cumulative 3-conductor sets C1={1},C3={1,3},C9={1,3,9}:
  R(E,C)      : sum_{f in C} N(E f^2)              = (3^R - 1)/2
  Rram(E,C)   : sum_{f in C} N(E f^2)+N(E q^2 f^2) = (3^R - 1)/2   (q-ramification allowed)
  Rspl(E,C)   : sum_{f in C} N_111(E f^2)          = (3^R - 1)/2   (q splits completely; only if (E/q)=1)
"""
import sys, math
from collections import defaultdict, Counter
import sympy as sp
from analyze_twist import load
def rk(n):
    r = round(math.log(2*n+1, 3))
    return r if (3**r-1)//2 == n else None
def ranks(D, Ds, q, k1, k2, v):
    T = lambda e, f, t: v[(e*3 + f)*3 + t]
    Nq = lambda e, f: v[18 + e*3 + f]
    out, nm = [], []
    for e, (E, k) in enumerate([("D", k1), ("D'", k2)]):
        for c in range(3):
            tot = sum(T(e, f, t) for f in range(c+1) for t in range(3))
            ram = tot + sum(Nq(e, f) for f in range(c+1))
            out += [rk(tot), rk(ram)]; nm += [f"R({E},{3**c})", f"Rram({E},{3**c})"]
            if k == 1:
                out.append(rk(sum(T(e, f, 0) for f in range(c+1)))); nm.append(f"Rspl({E},{3**c})")
    return out, nm
def nullspace(pats):
    M = sp.Matrix([list(p) + [1] for p in pats])
    res = []
    for v in M.nullspace():
        v = v * sp.ilcm(*[x.q for x in v]); g = sp.igcd(*[int(x) for x in v]); res.append([int(x / g) for x in v])
    return res
if __name__ == "__main__":
    if True:
        fn = " + ".join(sys.argv[1:])
        tab = defaultdict(Counter); NM = {}; nonrank = Counter()
        for row in (r for f in sys.argv[1:] for r in load(f)):
            D, Ds, q, k1, k2, v = row
            vals, nm = ranks(*row)
            key = ('+' if D > 0 else '-', '3|D' if D % 3 == 0 else '3∤D', f'q≡{q%3}(3)', f'(D/q)={k1}', f"(D'/q)={k2}")
            if None in vals:
                nonrank[(key, tuple(nm[i] for i, x in enumerate(vals) if x is None))] += 1; continue
            tab[key][tuple(vals)] += 1; NM[key] = nm
        print("=====", fn)
        for k, c in nonrank.items(): print("  NOT a rank count:", k, c)
        for key in sorted(tab):
            pats = list(tab[key]); nm = NM[key]
            print(key, "#fields", sum(tab[key].values()), "#patterns", len(pats))
            # reduce: drop identically-equal relations by row-reducing nullspace
            ns = nullspace(pats)
            M = sp.Matrix(ns).rref()[0] if ns else sp.Matrix([])
            for i in range(M.rows):
                w = [x for x in M.row(i)]; w = [x * sp.ilcm(*[y.q for y in w]) for x in w]
                w = [int(x) for x in w]
                if any(w): print("    ", " ".join(f"{c:+d}·{n}" for c, n in zip(w, nm + ['1']) if c), "= 0")
