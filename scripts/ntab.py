"""Load cubic field discriminant table; provide N(D) = #cubic fields (up to iso) of discriminant D."""
import numpy as np, os
HERE = os.path.dirname(os.path.abspath(__file__))
def load(X="3e7"):
    D = np.loadtxt(os.path.join(HERE, "..", "data", f"cubic_disc_{X}.txt"), dtype=np.int64)
    B = int(float(X))
    pos = np.bincount(D[D > 0], minlength=B + 1)
    neg = np.bincount(-D[D < 0], minlength=B + 1)
    return B, pos, neg
class NTab:
    def __init__(self, X="3e7"):
        self.B, self.pos, self.neg = load(X)
        squarefree_sieve(self.B)
    def __call__(self, D):
        a = abs(D)
        if a > self.B: raise ValueError(f"|D|={a} beyond table bound {self.B}")
        return int(self.pos[a] if D > 0 else self.neg[a])
_SF = None
def squarefree_sieve(B):
    global _SF
    sf = np.ones(B + 1, dtype=bool); sf[0] = False
    i = 2
    while i * i <= B:
        sf[i * i::i * i] = False; i += 1
    _SF = sf
def is_fund(D):
    if D in (0, 1): return False
    if D % 4 == 1:
        return bool(_SF[abs(D)])
    if D % 4 == 0:
        m = D // 4
        if m % 4 in (2, 3):
            return bool(_SF[abs(m)])
    return False
def mirror(D):
    """Scholz mirror fundamental discriminant of Q(sqrt(-3D))."""
    if D % 3 == 0: return -D // 3
    return -3 * D
