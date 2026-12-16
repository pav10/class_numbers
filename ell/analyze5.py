import re, glob, sys
from collections import defaultdict, Counter
import sympy as sp
rows = []
for fn in glob.glob('rows5_*.txt'):
    for L in open(fn):
        nums = list(map(int, re.findall(r'-?\d+', L)))
        D = nums[0]; k = nums[1:4]; e, f = nums[4:6]; F = nums[6:]
        F = [F[4*j:4*j+4] for j in range(9)]
        rows.append((D, k, F))
J = range(0, 9)
names = [f"r_k(5^{a})" for a in range(3)] + [f"e_psi(P^{j})" for j in J] + [f"e_psi3(P^{j})" for j in J]
def feats(k, F): return k + [F[j][1] for j in J] + [F[j][3] for j in J]
def kr5(D):
    r = D % 5
    return 0 if r == 0 else (1 if r in (1, 4) else -1)
tab = defaultdict(Counter)
for D, k, F in rows:
    tab[('+' if D > 0 else '-', f'(D/5)={kr5(D)}')][tuple(feats(k, F))] += 1
for key in sorted(tab):
    pats = list(tab[key])
    M = sp.Matrix([list(p) + [1] for p in pats])
    ns = M.nullspace()
    print(key, "#fields", sum(tab[key].values()), "#patterns", len(pats))
    if ns:
        R = sp.Matrix([list(v.T) for v in ns]).rref()[0]
        for i in range(R.rows):
            w = list(R.row(i)); den = sp.ilcm(*[x.q for x in w]); w = [int(x*den) for x in w]
            if any(w) and sum(1 for x in w if x) >= 2:
                print("    ", " ".join(f"{c:+d}·{n}" for c, n in zip(w, names + ['1']) if c), "= 0")
