\\ Test conjecture (*): for fundamental D (!= -3), mirror D', prime q != 3, q ∤ D D', (D'/q) = 1:
\\   Rram_q(D,c) - Rspl_q(D',c*) = R(D,c) - R(D',c*) + 1
\\ pairs (c,c*): 3∤D: (1,3),(9,1);  3|D: (1,9),(3,3).   Ranks read from cumulative counts (3^R-1)/2.
mirror(D) = if (D % 3 == 0, -D/3, -3*D);
cub(E) = if (E > 0, nflist("S3", E, 0), nflist("S3", -E, 1));
ncub(E) = #cub(E);
nsplit(E, q) = { my(L = cub(E), c = 0); for (i = 1, #L, if (#idealprimedec(nfinit(L[i]), q) == 3, c++)); c };
rk(n) = { my(r = round(log(2*n+1)/log(3))); if ((3^r-1)/2 != n, error("not a rank count ", n)); r };
cond(c) = if (c == 1, [1], if (c == 3, [1,3], [1,3,9]));
R(E, c) = rk(sum(i = 1, #cond(c), ncub(E*cond(c)[i]^2)));
Rram(E, c, q) = rk(sum(i = 1, #cond(c), ncub(E*cond(c)[i]^2) + ncub(E*q^2*cond(c)[i]^2)));
Rspl(E, c, q) = rk(sum(i = 1, #cond(c), nsplit(E*cond(c)[i]^2, q)));
test(D, q) = {
  my(Ds = mirror(D), prs = if (D % 3, [[1,3],[9,1]], [[1,9],[3,3]]), res = []);
  foreach(prs, pr,
    my(c = pr[1], cs = pr[2], lhs = Rram(D, c, q) - Rspl(Ds, cs, q), rhs = R(D, c) - R(Ds, cs) + 1);
    res = concat(res, [[c, cs, lhs, rhs, R(D,c), R(Ds,cs)]]));
  res
};
\\ run over a list of D and q; print failures and a summary line
run(Ds, qs, fname) = {
  my(nt = 0, nf = 0);
  write1(fname, "");
  foreach(Ds, D, foreach(qs, q,
    my(Dm = mirror(D));
    if (D == -3 || !isfundamental(D) || D % q == 0 || Dm % q == 0 || kronecker(Dm, q) != 1, next);
    my(t = test(D, q));
    for (i = 1, #t, nt++; if (t[i][3] != t[i][4], nf++; write(fname, "FAIL ", D, " ", q, " ", t[i])));
    write(fname, "ok ", D, " ", q, " ", t)));
  write(fname, "SUMMARY tests=", nt, " failures=", nf);
};
