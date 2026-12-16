# Nakagawa / Kishi-type identities for cubic field counts: exploratory check

**Goal.** Look for identities like Nakagawa's Theorem 0.4 (used in arXiv:2608.11904, §5) and
Kishi's Theorem 7.1, ideally ones that would give infinitely many cubic fields with
discriminant ±p (p prime).

Notation. N(d) is the number of cubic fields (up to isomorphism) of discriminant d.
D is a fundamental discriminant (D ≠ −3), k = Q(√D), and D′ is the Scholz mirror
(D′ = −3D if 3 ∤ D, D′ = −D/3 if 3 | D), with k′ = Q(√D′). Every cubic field of
discriminant D·f² has quadratic resolvent k and conductor f. Write

* R(D,c) for the 3-rank of the minus part of Cl_c(k)/3, for c ∈ {1,3,9}. Equivalently,
  Σ_{f | c} N(D f²) = (3^{R(D,c)} − 1)/2.
* Rram_q(D,c): the same rank, but with ramification at q also allowed (modulus c·q).
* Rspl_q(D,c): the same rank, but counting only fields in which q splits completely
  (type 111). This is only defined when q splits in k.

## 1. Sanity checks (all pass)

* **Nakagawa Thm 0.4.** Checked for all 112,583 imaginary quadratic fields with 81n ≤ 3·10⁷.
  There were no failures.
* **3-power conductors only.** I searched for every linear identity (with a constant term)
  among N(D), N(9D), N(81D), N(D′), N(9D′), N(81D′), split by sign, by 3 | D, and by D mod 9.
  Across ≈ 75k fields, the only identities are:
  * Nakagawa's two identities, seen from both sides of the mirror pair;
  * vanishing statements. One is Kishi's condition: v₃(D_K) = 5 occurs only when D ≡ 6 (mod 9).

  **So there is nothing new at the prime 3 alone.** Thm 0.4 together with the
  vanishing conditions is the complete linear theory there.

## 2. Divisibility by 3^r at conductors prime to 3

Let 3^r = 2N(D)+1. For f > 1 with 3 ∤ f, the cubic fields of conductor exactly f are
permuted freely by the unramified characters. Hence **3^r | N(D f²)**. In particular, for a
prime q ≠ 3,

  N(D q²) ∈ {0, 3^r}.

I checked this for all |D| < 30000 and q ≤ 31 (≈164k cases), with no violations.

*Consequence.* N(−p q²) ≥ 2 for a single prime q ≠ 3 implies 3 | h(−p), and so a field of
discriminant −p exists.

## 3. Twisted Nakagawa identities (main finding)

I added an auxiliary prime q ≠ 3, allowing ramification at q, or requiring q to split
completely. A linear-relation search on the ranks, using q = 5, 7, 11, 13 and ≈ 6.5k fields,
gave one uniform pattern.

Pair the conductors as (c, c*) = (1,3), (9,1) if 3 ∤ D, and (1,9), (3,3) if 3 | D.
Nakagawa's theorem says that the reflection defect δ = R(D,c) − R(D′,c*) is a constant:

| | 3 ∤ D | 3 \| D |
|---|---|---|
| D < 0 | δ(1)=0, δ(9)=1 | δ(1)=0, δ(3)=1 |
| D > 0 | δ(1)=−1, δ(9)=0 | δ(1)=−1, δ(3)=0 |

**(★) Conjecture / observation.** Let q ≠ 3 be a prime with q ∤ DD′ that splits in
k′ = Q(√D′). Then

  Rram_q(D,c) − Rspl_q(D′,c*) = R(D,c) − R(D′,c*) + 1.

In words: allowing q to ramify on one side, while forcing q to split on the mirror side, raises
the defect by exactly 1. If q splits in k′, the local minus part at q automatically has a
3-part. The case where q splits in k is (★) with the roles of D and D′ swapped.

**Verification.** I tested (★) on fresh data not used to find it:
* 400 + 400 random D with |D| ≤ 60000, using q ∈ {17,19,23,29,31,37,41,43,2};
* all D = ±p (p prime, sign chosen so that ±p is a fundamental discriminant) with
  p < 40000, using q ∈ {5,7,11,13,17,19}.

That is **22,218 tests, with 0 failures** (`data/star_*.txt`).

Explicit forms, for 3 ∤ n and −n an imaginary fundamental discriminant, where N₁₁₁ counts
fields in which q splits completely:

* If (3n/q) = 1:
  * N(−n) + N(−nq²) = 3·[N₁₁₁(3n) + N₁₁₁(27n)] + 1
  * N(−n) + N(−81n) + N(−nq²) + N(−81nq²) = 9·N₁₁₁(3n) + 4
* If (−n/q) = 1:
  * 3·N₁₁₁(−n) + 1 = N(3n) + N(27n) + N(3nq²) + N(27nq²)
  * N₁₁₁(−n) + N₁₁₁(−81n) = N(3n) + N(3nq²)

Compare Nakagawa: N(3n) + N(27n) = N(−n) and N(−n) + N(−81n) = 3N(3n) + 1.

**Novelty: probably none.** (★) looks like an instance of Gras' T–S reflection theorem
(Leopoldt–Kuroda Spiegelung with ramification set T and splitting set S swapped). It is also
plausibly covered by Cohen–Morra ("Counting cubic extensions with given quadratic resolvent")
and by O'Dorney's local-condition generalisations of Ohno–Nakagawa. This needs a literature
check before it is used.

## 4. What this means for cubic fields of prime discriminant

Take p ≡ 3 (mod 4) with p > 3, let r = rk₃ Cl(Q(√−p)), and let s = rk₃ Cl(Q(√3p)), so
s ≤ r ≤ s+1. Nakagawa gives

  N(3p) = (3^s−1)/2,  N(27p) = (3^r−3^s)/2,  N(−81p) = (3^{s+1}−3^r)/2.

Equivalent criteria for N(−p) ≥ 1 (that is, r ≥ 1):

1. N(3p) + N(27p) ≥ 1. **Any** cubic field with discriminant 3p or 27p will do.
2. N(−81p) ≥ 2.
3. N(−p q²) ≠ 1 for some (equivalently, for every) prime q with (3p/q) = 1. This follows
   from (★): if r = 0, then N(−pq²) = 1 for all such q.

**Obstruction.** Every identity found (Nakagawa, Kishi, the q-twists (★)) is a relation
between ranks that is consistent with r = 0. For example, p = 7: h(−7) = h(21) = 1, and every
identity holds. So no identity of this kind can force N(±p) ≥ 1 on its own. Each one
converts "3 | h(−p)" into an equivalent existence statement on the mirror side or at another
conductor. Infinitely many such p still needs a separate input, which is analytic (a sieve) or
comes from an explicit family.

**Explicit family (imaginary case).** x³ − 3c x + b has discriminant 27(4c³ − b²). If
p = 4c³ − b² is prime and the polynomial is irreducible, its field has discriminant 27p or
3p. By criterion 1, a cubic field of discriminant −p then exists. This is a one-line proof,
via Nakagawa, of the classical Nagell–Hartung construction. So:

  *infinitely many primes of the form 4c³ − b² ⇒ infinitely many cubic fields of discriminant −p.*

As far as I know, whether there are infinitely many such primes (a thin, weighted-cubic
polynomial set, density ≍ X^{5/6}) is open, but this needs checking.

Numerical check (`scripts/nagell_family.gp`): there are 10,045 primes p = 4c³ − b² < 2·10⁶
with c ≤ 20000. For every one, the field has discriminant 27p or 3p, and a field of
discriminant −p exists (0 anomalies). They are about **1/3** of the 30,962 primes
p ≡ 3 (mod 4) below 2·10⁶ with 3 | h(−p). (In general 4c³ = b² + p e² for some e; the
family above is the case e = 1.)

**Real case is harder.** For p ≡ 1 (mod 4), N(p) ≥ 1 needs s ≥ 1 for Q(√p). On the mirror
side only N(81p) ≥ 2 or N(−27p) ≥ 2 work. A single field of discriminant −3p or −27p is
consistent with s = 0, so the same polynomial trick does not apply.

## Files

* `scripts/gen_cubic.gp`: all cubic field discriminants up to X (PARI `nflist`).
  `data/cubic_disc_*.txt` is not committed; regenerate it, which takes about 3 minutes for 3·10⁷.
* `scripts/ntab.py`, `scripts/search3.py`: Nakagawa check and the 3-power identity search.
* `scripts/twist_rows.gp`, `scripts/analyze_twist.py`, `scripts/rank_relations.py`: the q-twist
  search and rank relations (`data/rel_q*.txt`).
* `scripts/verify_star.gp`, `scripts/run_star.sh`: independent verification of (★).
* `scripts/nagell_family.gp`: the primes 4c³ − b² and fields of discriminant −p.
