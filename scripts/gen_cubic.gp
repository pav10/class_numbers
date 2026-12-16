\\ Generate discriminants of all cubic fields with |D| <= X; writes "D" one per field
gen(X, fname) = {
  my(L, out = List());
  for (s = 0, 1,
    L = nflist("S3", [1, X], s);
    for (i = 1, #L, listput(out, nfdisc(L[i]))));
  L = nflist("C3", [1, X]);
  for (i = 1, #L, listput(out, nfdisc(L[i])));
  out = vecsort(Vec(out));
  write1(fname, "");
  for (i = 1, #out, write(fname, out[i]));
  #out
};
