\\ ell = 5 reflection data.  k = Q(sqrt D);  F_D = cyclic quartic field of the character psi = omega*chi_D
\\ (omega = mod-5 cyclotomic character), F_D = Q(sqrt(beta D)), beta = -(5+2 sqrt5): poly x^4 + 10 D x^2 + 5 D^2.
\\ For each modulus 5^a (a=0..2) on k and P^j (P | 5 in F, j=0..8) on F we record the F_5-dimension of
\\ eigenspaces of (ray class group)/5.  On F the eigenspace "psi^i" is where Frob_p acts by (p*chi_D(p))^i.
l = 5;
eigdim(bnr, aut, lam) = {
  my(cyc = bnr.cyc, idx = [i | i <- [1..#cyc], cyc[i] % l == 0]);
  if (!#idx, return(0));
  my(M = bnrgaloismatrix(bnr, aut), A = matrix(#idx, #idx, i, j, M[idx[i], idx[j]]) * Mod(1, l));
  #idx - matrank(A - lam * matid(#idx))
};
krow(D) = {
  my(bnf = bnfinit(x^2 - D, 1), aut = nfgaloisconj(bnf)[2]);
  if (subst(aut, x, x) == x, aut = nfgaloisconj(bnf)[1]);
  vector(3, a, eigdim(bnrinit(bnf, l^(a-1)), aut, -1))
};
frow(D) = {
  my(P = polredbest(x^4 + 10*D*x^2 + 5*D^2), bnf = bnfinit(P, 1), gal = galoisinit(bnf), p = 2, pr, sig, lam);
  while (p % 5 == 0 || p % 5 == 1 || p % 5 == 4 || D % p == 0 || bnf.index % p == 0 || kronecker(D, p) == 0, p = nextprime(p+1));
  pr = idealprimedec(bnf, p)[1];
  sig = idealfrobenius(bnf, gal, pr);
  lam = Mod(p * kronecker(D, p), l);              \\ = psi(Frob_p), a primitive 4th root of unity mod 5
  my(aut = galoispermtopol(gal, sig), P5 = idealprimedec(bnf, 5));
  my(res = List());
  if (#P5 != 1, error("5 not totally ramified/inert?", D));
  for (j = 0, 8,
    my(bnr = bnrinit(bnf, idealpow(bnf, P5[1], j)));
    listput(res, vector(4, i, eigdim(bnr, aut, lam^(i-1)))));   \\ [psi^0, psi^1, psi^2, psi^3]
  [P5[1].e, P5[1].f, Vec(res)]
};
run(X, fname) = {
  write1(fname, "");
  for (a = 3, X, foreach([a, -a], D,
    if (!isfundamental(D) || D == 5, next);
    my(kr = krow(D), fr = frow(D));
    write(fname, D, " ", kr, " ", fr[1], " ", fr[2], " ", fr[3])));
};
chunk(i, X) = {
  my(fname = Str("rows5_", i, ".txt")); write1(fname, "");
  for (a = 3, X, if (a % 4 != i, next); foreach([a, -a], D,
    if (!isfundamental(D) || D == 5, next);
    my(kr = krow(D), fr = frow(D));
    write(fname, D, " ", kr, " ", fr[1], " ", fr[2], " ", fr[3])));
};
