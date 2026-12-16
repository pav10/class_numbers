\\ ell-ranks of Cl(Q(sqrt D)) for fundamental D, and joint distribution with "partner" fields
\\ Q(sqrt(t*D)) (squarefree kernel), t in {-1, ell*, -ell*}, ell* = (-1)^((ell-1)/2) ell.
rk(D, l) = { my(c = quadclassunit(D).cyc); #select(x -> x % l == 0, c) };
fd(m) = { my(s = core(m)); if (s % 4 == 1, s, 4*s) };   \\ fundamental disc of Q(sqrt m)
pairs(l, X) = {
  my(ls = if (l % 4 == 1, l, -l), T = [-1, ls, -ls], M = Map());
  for (a = 5, X, foreach([a, -a], D,
    if (!isfundamental(D), next);
    my(r = rk(D, l));
    for (j = 1, #T, my(E = fd(T[j]*D)); if (E == 1 || abs(E) > 4*X, next);
      my(key = [T[j], sign(D), D % l == 0, r, rk(E, l)]);
      mapput(M, key, if (mapisdefined(M, key), mapget(M, key), 0) + 1))));
  my(K = Vec(M)~); \\ keys
  K = vecsort(Mat(M)[,1]~);
  for (i = 1, #K, print(l, " t=", K[i][1], " sgnD=", K[i][2], " l|D=", K[i][3], " (r_D, r_tD)=(", K[i][4], ",", K[i][5], "): ", mapget(M, K[i])));
};
pairs(5, 30000);
pairs(7, 30000);
quit;
