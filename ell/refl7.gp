\\ ell = 7 reflection data.  k = Q(sqrt D);  F_D = cyclic sextic field of psi = omega*chi_D (omega = mod-7
\\ cyclotomic character):  F_D = (cyclic cubic field of conductor 7) * Q(sqrt(-7D)).
\\ Ranks: r_k(7^a) = F_7-dim of minus part of Cl_{7^a}(k)/7;  e_i(P^j) = F_7-dim of the psi^i-eigenspace of
\\ Cl_{P^j}(F_D)/7, where Frob_p acts on the psi^i-part by (p*chi_D(p))^i.  (bnfinit assumes GRH.)
l = 7;
eigdim(bnr, aut, lam) = {
  my(cyc = bnr.cyc, idx = [i | i <- [1..#cyc], cyc[i] % l == 0]);
  if (!#idx, return(0));
  my(M = bnrgaloismatrix(bnr, aut), A = matrix(#idx, #idx, i, j, M[idx[i], idx[j]]) * Mod(1, l));
  #idx - matrank(A - lam * matid(#idx))
};
krow(D) = {
  my(bnf = bnfinit(x^2 - D, 1), auts = nfgaloisconj(bnf), aut = if (auts[1] == x, auts[2], auts[1]));
  vector(3, a, eigdim(bnrinit(bnf, l^(a-1)), aut, -1))
};
JMAX = 9;
frow(D) = {
  my(d2 = core(-7*D), P = polredbest(polcompositum(x^3 + x^2 - 2*x - 1, x^2 - d2)[1]));
  my(bnf = bnfinit(P, 1), gal = galoisinit(bnf), p = 2, lam);
  while (1, if (D % p && bnf.index % p && p != l && kronecker(D, p) != 0,
      lam = Mod(p * kronecker(D, p), l); if (lam == 3 || lam == 5, break)); p = nextprime(p + 1));
  my(sig = idealfrobenius(bnf, gal, idealprimedec(bnf, p)[1]), aut = galoispermtopol(gal, sig));
  my(P7 = idealprimedec(bnf, l), res = List());
  my(rad = P7[1]); for (t = 2, #P7, rad = idealmul(bnf, rad, P7[t]));
  for (j = 0, JMAX,
    my(bnr = bnrinit(bnf, idealpow(bnf, rad, j)));
    listput(res, vector(6, i, eigdim(bnr, aut, lam^(i-1)))));
  [#P7, P7[1].e, Vec(res)]
};
chunk(i, n, X0, X1) = {
  my(fname = Str("rows7_", i, ".txt")); write1(fname, "");
  my(c = 0);
  for (a = X0, X1, foreach([a, -a], D,
    if (!isfundamental(D) || D == -7, next);
    c++; if (c % n != i, next);
    my(kr = krow(D), fr = frow(D));
    write(fname, D, " ", kr, " ", fr[1], " ", fr[2], " ", fr[3])));
};
