read("refl5.gp");
\\ conjectured relations (from |D| <= 2500); stable psi-index: P^8 if 5 inert in k, P^5 if split, P^8 if ramified
check(i, X0, X1) = {
  my(fname = Str("check5_", i, ".txt"), nt = 0, nf = 0); write1(fname, "");
  for (a = X0, X1, if (a % 4 != i, next); foreach([a, -a], D,
    if (!isfundamental(D), next);
    my(kr = krow(D), F = frow(D)[3], s = kronecker(D, 5), st = if (s == 1, 6, 9), im = (D < 0), ok);
    my(epsi = vector(9, j, F[j][2]));
    if (s != 0,
      ok = (kr[1] == epsi[st] - (1 - im)) && (kr[3] == epsi[1] + im),
      ok = (kr[2] == epsi[4] + im) && (!im || kr[1] == epsi[9]));
    nt++; if (!ok, nf++; write(fname, "FAIL ", D, " ", kr, " ", epsi))));
  write(fname, "SUMMARY tests=", nt, " failures=", nf);
};
