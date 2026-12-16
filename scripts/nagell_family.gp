\\ Primes p = 4c^3 - b^2 (b odd): x^3 - 3c x + b has disc 27p, so its field has disc 27p or 3p,
\\ hence (Nakagawa Thm 0.4: N(3p) + N(27p) = N(-p)) there is a cubic field of disc -p.
\\ Check this numerically, and compare with all primes p = 3 mod 4, p < X, with 3 | h(-p).
\\ Usage: gp -q nagell_family.gp < /dev/null
nagell(X, CMAX) = {
  my(S = Map(), cnt = 0, bad = 0, tot = 0, cov = 0);
  for (c = 1, CMAX,
    my(b0 = sqrtint(max(0, 4*c^3 - X)));
    if (b0 % 2 == 0, b0++);
    forstep (b = b0, sqrtint(4*c^3), 2,
      my(p = 4*c^3 - b^2);
      if (p > X || p <= 3 || !isprime(p) || mapisdefined(S, p), next);
      my(P = x^3 - 3*c*x + b);
      if (!polisirreducible(P), next);
      my(dK = nfdisc(P));
      if (dK != 27*p && dK != 3*p, bad++; print("unexpected disc ", [c, b, p, dK]));
      if (#nflist("S3", p, 1) < 1, bad++; print("NO field of disc -p: ", [c, b, p]));
      mapput(S, p, [c, b]); cnt++));
  forprime (p = 5, X,
    if (p % 4 == 3 && quadclassunit(-p).no % 3 == 0, tot++; if (mapisdefined(S, p), cov++)));
  print("X = ", X, ", c <= ", CMAX);
  print("distinct primes p = 4c^3 - b^2 < X (irreducible poly): ", cnt, "; anomalies: ", bad);
  print("primes p = 3 mod 4, p < X, with 3 | h(-p): ", tot, "; of the form 4c^3 - b^2 (c <= CMAX): ", cov);
};
nagell(2*10^6, 20000);
quit;
