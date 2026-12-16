"""Find all linear identities (with constant) among twisted features, per class."""
import sys, re
from collections import defaultdict, Counter
import sympy as sp
T = ['111', '12', '3']
names = []
for E in ("D", "D'"):
    for f in (1, 9, 81):
        for t in T: names.append(f"N_{t}({E}·{f})")
for E in ("D", "D'"):
    for f in (1, 9, 81): names.append(f"N({E}q²·{f})")
def load(fn):
    out = []
    for line in open(fn):
        m = re.match(r"(-?\d+) (-?\d+) (\d+) (-?\d+) (-?\d+) \[(.*)\]", line.strip())
        if not m: continue
        D, Ds, q, k1, k2 = map(int, m.groups()[:5]); v = [int(x) for x in m.group(6).split(",")]
        out.append((D, Ds, q, k1, k2, v))
    return out
def nullspace(pats):
    M = sp.Matrix([list(p) + [1] for p in pats])
    res = []
    for v in M.nullspace():
        v = v * sp.ilcm(*[x.q for x in v]); g = sp.igcd(*[int(x) for x in v]); res.append([int(x / g) for x in v])
    return res
def fmt(v): return " ".join(f"{c:+d}·{n}" for c, n in zip(v, names + ['1']) if c) + " = 0"
if __name__ == "__main__":
    for fn in sys.argv[1:]:
        rows = defaultdict(Counter)
        for D, Ds, q, k1, k2, v in load(fn):
            c = ('+' if D > 0 else '-', '3|D' if D % 3 == 0 else '3∤D', f"(D/q)={k1}", f"(D'/q)={k2}",
                 f"v3ok={'D/3≡2(3)' if D%3==0 and (D//3)%3==2 else ('D\'/3≡2(3)' if Ds%3==0 and (Ds//3)%3==2 else 'no')}")
            rows[c][tuple(v)] += 1
        print("=====", fn)
        for c in sorted(rows):
            pats = list(rows[c]); print(c, "#fields", sum(rows[c].values()), "#patterns", len(pats))
            for v in nullspace(pats):
                if sum(1 for x in v if x) >= 2: print("    ", fmt(v))
