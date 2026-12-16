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

## 0. Literature check (16 December 2026): everything found here is already known

* **(★) and its explicit forms (§3).** These follow from Cohen–Thorne, *Dirichlet series
  associated to cubic fields with given quadratic resolvent*, arXiv:1301.3563, Theorem 2.5. They
  prove c_D Φ_D(s) = ½M₁(s)∏(1+2/p^s) + Σ_{E ∈ L_{D*} ∪ L_{−27D}} M_{2,E}(s)∏(1+ω_E(p)/p^s),
  where ω_E(p) = 2 if p is totally split in E and −1 if p is inert. Their proof builds on
  Cohen–Morra (arXiv:1003.1869) and uses Ohno–Nakagawa. Take q ≠ 3 with (−3D/q) = 1 and read
  off the coefficient of q^{−s}: c_D N(Dq²) = 1 + 3·#{E : q totally split in E} − #L₃(D).
  For D = −n with 3 ∤ n, together with Nakagawa, this is exactly
  N(−n) + N(−nq²) = 3[N₁₁₁(3n) + N₁₁₁(27n)] + 1. The other conductor pairs come from the
  coefficients of (3^a q)^{−s}.
* **The proof route (§3a).** Cohen–Rubinstein-Salzedo–Thorne, arXiv:1405.1075, Remark 1.6,
  credit F. Calegari with the observation that their results also follow from Poitou–Tate
  together with the Greenberg–Wiles formula ([DDT, Thm 2.18]).
* **ℓ = 5, 7 (§3b).**
  * The first relation, r_k(1) = e_ψ(P^∞) − [D > 0], is Cohen–Rubinstein-Salzedo–Thorne,
    arXiv:1405.1075, Theorems 1.2 and 1.3, for every odd prime ℓ. There it is a count of
    D_ℓ-fields of discriminant D^{(ℓ−1)/2} against F_ℓ-fields (with a Galois condition) of
    discriminants ℓ^{ℓ−2}|D|^{(ℓ−1)/2} and ℓ^ℓ|D|^{(ℓ−1)/2}. For ℓ = 3 it is Nakagawa.
    Their Cor. 1.4 is the condition-free version for ℓ = 5.
  * Both relations, the second included (r_k(ℓ²) = e_ψ(1) + [D < 0]), are special cases of
    Cohen–Thorne, *On D_ℓ-extensions of odd prime degree ℓ*, arXiv:1609.09153, Cor. 8.9
    (= [CRST, Cor. 3.5]). There |G_b| = ℓ^{r(b)} with
    r(b) = 1 − r₂(D) − z(b) + rk_ℓ Cl_{b*∩K}(K), for the mirror-side conductors
    b = 1, ℓ, ℓ^{ℓ/(ℓ−1)} paired with b*∩K = ℓ², ℓ, 1.
  * The q-twists for general ℓ are the Euler factors of their Theorem 7.3: ω_χ(p) = ℓ − 1 or
    −1, according to splitting in the F_ℓ-fields.
* **Further generalizations.** O'Dorney, arXiv:2111.09784, proves Ohno–Nakagawa-type
  reflection theorems for rings, over number fields, and with local conditions, via adelic
  Fourier analysis. arXiv:2204.10924 does the same for quartic rings.
* **Prime discriminants.** I found no proof that infinitely many primes p satisfy
  3 | h(Q(√±p)), equivalently that infinitely many cubic fields have discriminant ±p. The
  complementary result, infinitely many p with 3 ∤ h(Q(√p)), is Belabas–Fouvry (Duke Math. J.
  98 (1999), 217–268). This search was not exhaustive.

So §§2–3b are numerical rediscoveries (useful as a check). What may still be worth pursuing is
§4: converting these identities into an existence result for prime discriminants, which needs
analytic input.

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

**Novelty: none** (see §0). (★) looks like an instance of Gras' T–S reflection theorem
(Leopoldt–Kuroda Spiegelung with ramification set T and splitting set S swapped). It is also
plausibly covered by Cohen–Morra ("Counting cubic extensions with given quadratic resolvent")
and by O'Dorney's local-condition generalisations of Ohno–Nakagawa. This needs a literature
check before it is used.

### 3a. Proof of (★) (sketch, one local input not yet checked)

Put M = F₃(χ_D) and M* = Hom(M, μ₃) = F₃(χ_{D′}) as G_ℚ-modules. Restriction to G_k gives an
isomorphism H¹(ℚ, M) ≅ Hom(G_k, F₃)^{χ_D}. Its nonzero elements, taken up to sign, correspond
exactly to the cubic fields with resolvent k. Local conditions then translate as follows:
* conductor | c at 3 is a subspace L₃(c) ⊂ H¹(ℚ₃, M);
* unramified at q is H¹_ur;
* ramification allowed at q is all of H¹(ℚ_q, M);
* q splits completely is 0.

Greenberg–Wiles (Poitou–Tate) says:

  dim Sel_𝓛(M) − dim Sel_{𝓛^⊥}(M*) = Σ_v (dim 𝓛_v − dim H⁰(ℚ_v, M)),

where H⁰(ℚ, M) = H⁰(ℚ, M*) = 0 because D ≠ −3. Compare the two Selmer structures that differ
only at q. The left side is (unramified on both sides) versus (all of H¹ on the M side, 0 on
the M* side). The difference of the right-hand sides is
dim H¹(ℚ_q, M) − dim H⁰(ℚ_q, M) = dim H²(ℚ_q, M) = dim H⁰(ℚ_q, M*), by the local Euler
characteristic for q ≠ 3 and local duality. This is 1 exactly when χ_{D′} is trivial at q,
that is, when q splits in k′. That is (★).

**Gap.** The argument needs L₃(c)^⊥ = L₃′(c*). In words: inside H¹(ℚ₃, M*), the exact
annihilator of the conductor-c classes must be the conductor-c* classes. This is a purely local
statement. It is implicit in Nakagawa Thm 0.5 and Kishi Thm 7.1, and is the 3-adic content of
Gras' T–S reflection theorem, but I have not checked it independently. Granted that fact, the
same formula with the ∞ term (−1 if D > 0) and the 3-adic terms also reproduces Nakagawa's
defects δ.

## 3b. Other primes ℓ: ℓ-divisibility of quadratic class numbers

The goal here is relations for ℓ | h(Q(√D)) with ℓ ≥ 5 (scripts in `ell/`).

**No quadratic partner.** I tabulated ℓ-ranks for ℓ = 5, 7 over fundamental D with
|D| ≤ 30000, against the partners Q(√tD) for t ∈ {−1, ℓ, −ℓ}
(`ell/quad_pairs.gp`, `ell/quad_pairs.out`). The frequency of ℓ | h(tD) is the same whether
or not ℓ | h(D); for example, for ℓ = 5, t = −5, D < 0 it is 0.023 vs 0.026. So there is
no Scholz-type coupling between quadratic fields. The reason: the reflection sends χ_D to
ψ = ω·χ_D, where ω is the mod-ℓ cyclotomic character. For ℓ ≥ 5 this ψ has order ℓ − 1,
so the mirror of Q(√D) is the cyclic field F_D of degree ℓ − 1 cut out by ψ. F_D contains
Q(√ℓ*).

**ℓ = 5: an analogue of Nakagawa.** Take F_D = Q(√(βD)) with β = −(5 + 2√5), a cyclic quartic
field containing Q(√5). Let P be the prime of F_D above 5. Define:
* e_ψ(P^j): the F₅-dimension of the ψ-eigenspace of Cl_{P^j}(F_D)/5, where Frob_p acts by
  p·χ_D(p) mod 5;
* r_k(5^a): the 5-rank of the minus part of Cl_{5^a}(k).

I computed these exactly in PARI for all fundamental D with |D| ≤ 2500 (1,522 fields), and
ran a linear-relation search (`ell/refl5.gp`, `ell/analyze5.py`). For 5 ∤ D it gives:

| | r_k(1) | r_k(25) |
|---|---|---|
| D < 0 | = e_ψ(P^∞) | = e_ψ(1) + 1 |
| D > 0 | = e_ψ(P^∞) − 1 | = e_ψ(1) |

Here P^∞ means P⁸ when 5 is inert in k and P⁵ when 5 splits. These are the ranks of the
stable ray class group. For 5 | D (imaginary): r_k(1) = e_ψ(P⁸) and r_k(5) = e_ψ(P³) + 1.

On a fresh range, 2500 < |D| ≤ 3700, all of these held: **729 tests, 0 failures**
(`ell/check5.gp`).

The same shape as Nakagawa holds in field-count language. Write N_{D5}(k, ≤m) = (5^{r_k(m)} − 1)/4
for the number of D₅-quintic fields with resolvent k and conductor dividing m. Write N_{F20}
similarly for the F₂₀-quintic fields (Frobenius group of order 20) with cyclic quartic
resolvent F_D; the ψ-part of a C₅-extension of F_D has Galois closure F₂₀. Then, for D < 0
and 5 ∤ D:

  N_{D5}(k, ≤1) = N_{F20}(F_D, ≤P^∞),  N_{D5}(k, ≤25) = 5·N_{F20}(F_D, ≤1) + 1.

Compare N(−n) = N(3n) + N(27n) and N(−n) + N(−81n) = 3N(3n) + 1. As a check,
`nflist("D5", D^2)` returns exactly (5^{r_5(D)} − 1)/4 fields for the D tested.
So 5 | h(D) is equivalent to the existence of an F₂₀-quintic field with resolvent F_D and
bounded conductor at 5. The prime-discriminant obstruction of §4 carries over unchanged.

**ℓ = 7.** Here ψ = ω·χ_D has order 6. The field F_D is the cyclic sextic compositum of the
cyclic cubic field of conductor 7 with Q(√(−7D)). Let P be the radical of 7 in F_D: a single
prime with e = 6 when 7 ∤ D, and a product of primes when 7 | D. Define e_ψ(P^j) as before,
with Frob_p acting by p·χ_D(p) mod 7. I computed everything in PARI (bnfinit, so GRH is
assumed) for all fundamental D with |D| ≤ 2000, 1,217 fields (`ell/refl7.gp`,
`ell/analyze7.py`). The linear-relation search returns exactly the ℓ = 5 pattern. For 7 ∤ D:

| | r_k(1) | r_k(49) |
|---|---|---|
| D < 0 | = e_ψ(P^∞) | = e_ψ(1) + 1 |
| D > 0 | = e_ψ(P^∞) − 1 | = e_ψ(1) |

Here P^∞ means P⁹ when 7 is inert in k and P⁷ when 7 splits. For 7 | D:
r_k(7) = r_k(49) = e_ψ(P²) + [D < 0]; if moreover D < 0, then r_k(1) = e_ψ(P⁹).

The search found no relation between r_k and the ψ³-part, which is the 7-part of
Cl(Q(√−7D)). This matches the absence of coupling between quadratic fields above.

On a fresh range, 2000 < |D| ≤ 2800, all of these held (with e_ψ(1) = e_ψ(P)): **485 tests,
0 failures** (`ell/check7.gp`). As a check, `nflist("D7", |D|^3)` returns (7^{r_7(D)} − 1)/6
septic D₇ fields for the D tested. So in field-count language, for D < 0 and 7 ∤ D:

  N_{D7}(k, ≤1) = N_{F42}(F_D, ≤P^∞),  N_{D7}(k, ≤49) = 7·N_{F42}(F_D, ≤1) + 1,

where F₄₂ is the Frobenius group of order 42 and the right-hand sides count F₄₂-septic fields
with sextic resolvent F_D.

**Uniform conjecture (ℓ = 3, 5, 7).** Let ψ = ω·χ_D, let F_D be the cyclic field of degree
ℓ − 1 cut out by ψ, and assume ℓ ∤ D. Then:
* the ℓ-rank of Cl(Q(√D)) equals the ψ-rank of the stable ray class group of F_D at ℓ,
  minus [D > 0];
* the ψ-rank of Cl(F_D) equals the minus-part ℓ-rank of Cl_{ℓ²}(Q(√D)), minus [D < 0].

For ℓ = 3, F_D = Q(√−3D) and this is Nakagawa's Theorem 0.5. Structurally it should be
Gras' reflection theorem (equivalently Greenberg–Wiles) for M = F_ℓ(χ_D), with "unramified"
on one side dual to "ℓ-adically stable" on the other. The ∞ term gives the shift by
[D > 0]. As with (★), the only unchecked ingredient is the local duality at ℓ.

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
