\\ For fundamental D (|D|<=M, q∤D, D != -3) and prime q != 3, output a row of features:
\\  class info, then for E in {D, D'} and f in {1,3,9}:
\\    split-type counts of q in cubic fields of disc E f^2  [#(111), #(12), #(3)]
\\  then for E in {D, D'}, f in {1,3,9}: N(E q^2 f^2)
\\ Splitting types use idealprimedec in the cubic field.
mirror(D) = if (D % 3 == 0, -D/3, -3*D);
cub(E) = if (E > 0, nflist("S3", E, 0), nflist("S3", -E, 1));
types(E, q) = {
  my(L = cub(E), c = [0,0,0]);
  for (i = 1, #L,
    my(nf = nfinit(L[i]), P = idealprimedec(nf, q), fs = vecsort(apply(x->x.f, P)));
    if (#P == 3, c[1]++, if (#P == 2, c[2]++, if (#P == 1 && fs[1] == 3, c[3]++, error("ramified?", E, q)))));
  c
};
rows(q, M, fname) = {
  write1(fname, "");
  for (a = 2, M, foreach([a, -a], D,
    if (D == -3 || !isfundamental(D) || D % q == 0, next);
    my(Ds = mirror(D), v = List());
    foreach([D, Ds], E, foreach([1,3,9], f, my(t = types(E*f^2, q)); for (j=1,3, listput(v, t[j]))));
    foreach([D, Ds], E, foreach([1,3,9], f, listput(v, #cub(E*q^2*f^2))));
    write(fname, D, " ", Ds, " ", q, " ", kronecker(D, q), " ", kronecker(Ds, q), " ", Vec(v))));
};
