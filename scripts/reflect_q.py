"""Tabulate rank data to find the reflection law at an auxiliary prime q.
For fundamental D with mirror D': r = rk3 Cl(Q(sqrt D)), etc. Using counts N=(3^r-1)/2."""
import sys, math
from collections import Counter, defaultdict
from analyze_twist import load
def rk(n):  # n = (3^r-1)/2  -> r
    r = round(math.log(2*n+1, 3)); assert (3**r-1)//2 == n, n; return r
for fn in sys.argv[1:]:
    tab = defaultdict(Counter)
    for D, Ds, q, k1, k2, v in load(fn):
        # v layout: E in (D,D'), f in (1,9,81 as f=1,3,9), types (111,12,3) ; then N(Eq^2 f^2)
        T = lambda e, f, t: v[(e*3 + f)*3 + t]
        Nq = lambda e, f: v[18 + e*3 + f]
        ND = sum(T(0,0,t) for t in range(3)); NDs = sum(T(1,0,t) for t in range(3))
        r, s = rk(ND), rk(NDs)
        # q-split sub-rank on each side: fields of disc E in which q splits completely
        rq = rk(T(0,0,0)) if k1 == 1 else None
        sq = rk(T(1,0,0)) if k2 == 1 else None
        epsD = Nq(0,0) // max(1, 2*ND+1) if Nq(0,0) else 0      # N(Dq^2) = eps*3^r
        epsDs = Nq(1,0) // max(1, 2*NDs+1) if Nq(1,0) else 0
        sgn = '+' if D > 0 else '-'
        key = (sgn, 'q≡%d(3)' % (q % 3), '(D/q)=%d' % k1, "(D'/q)=%d" % k2)
        # record relation candidates
        tab[key][(r, s, rq, sq, epsD, epsDs)] += 1
    print("=====", fn)
    for key in sorted(tab):
        print(key)
        for k, c in sorted(tab[key].items(), key=lambda x: str(x)):
            print("     r=%s s'=%s r_q=%s s'_q=%s eps(Dq²)=%s eps(D'q²)=%s : %d" % (*k, c))
