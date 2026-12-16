import re, glob
from collections import defaultdict, Counter
import sympy as sp
rows = []
for fn in glob.glob('rows7_*.txt'):
    for L in open(fn):
        nums = list(map(int, re.findall(r'-?\d+', L)))
        D = nums[0]; k = nums[1:4]; F = nums[6:]
        rows.append((D, k, [F[6*j:6*j+6] for j in range(10)]))
J = range(10); EIG = [1, 3, 5]
names = [f"r_k(7^{a})" for a in range(3)] + [f"e_psi{i}(P^{j})" for i in EIG for j in J]
def feats(k, F): return k + [F[j][i] for i in EIG for j in J]
def kr7(D):
    r = D % 7
    return 0 if r == 0 else (1 if r in (1, 2, 4) else -1)
tab = defaultdict(Counter)
for D, k, F in rows:
    tab[('+' if D > 0 else '-', f'(D/7)={kr7(D)}')][tuple(feats(k, F))] += 1
print("fields:", len(rows))
for key in sorted(tab):
    pats = list(tab[key])
    ns = sp.Matrix([list(p) + [1] for p in pats]).nullspace()
    print(key, "#fields", sum(tab[key].values()), "#patterns", len(pats))
    if ns:
        R = sp.Matrix([list(v.T) for v in ns]).rref()[0]
        for i in range(R.rows):
            w = list(R.row(i)); den = sp.ilcm(*[x.q for x in w]); w = [int(x*den) for x in w]
            if sum(1 for x in w if x) >= 2 and any(w[i] for i in range(3)) :
                print("    ", " ".join(f"{c:+d}·{n}" for c, n in zip(w, names + ['1']) if c), "= 0")
