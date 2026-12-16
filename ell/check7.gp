read("refl7.gp");
\\ relations found for |D| <= 2000; tested here on a fresh range
check(i, n, X0, X1) = {
  my(fname = Str("check7_", i, ".txt"), nt = 0, nf = 0, c = 0); write1(fname, "");
  for (a = X0, X1, foreach([a, -a], D,
    if (!isfundamental(D) || D == -7, next);
    c++; if (c % n != i, next);
    my(kr = krow(D), F = frow(D)[3], s = kronecker(D, 7), im = (D < 0), ok);
    my(e = vector(10, j, F[j][2]), st = if (s == 1, 8, 10));
    if (s != 0,
      ok = (kr[1] == e[st] - (1 - im)) && (kr[3] == e[1] + im) && (e[1] == e[2]),
      ok = (kr[2] == e[3] + im) && (kr[3] == e[3] + im) && (!im || kr[1] == e[10]));
    nt++; if (!ok, nf++; write(fname, "FAIL ", D, " ", kr, " ", e))));
  write(fname, "SUMMARY tests=", nt, " failures=", nf);
};
