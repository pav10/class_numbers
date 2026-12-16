#!/bin/bash
# 4 parallel jobs: random D (both signs) with fresh q's, and prime discriminants +-p
cd "$(dirname "$0")"
gp -q -s 4G >/dev/null 2>../data/star_err1.log <<'G' &
read("verify_star.gp"); setrand(1);
Ds = vector(400, i, my(a = random(60000) + 5); if (random(2), a, -a));
run(Ds, [17, 19, 23, 29], "../data/star_random_A.txt");
G
gp -q -s 4G >/dev/null 2>../data/star_err2.log <<'G' &
read("verify_star.gp"); setrand(2);
Ds = vector(400, i, my(a = random(60000) + 5); if (random(2), a, -a));
run(Ds, [31, 37, 41, 43, 2], "../data/star_random_B.txt");
G
gp -q -s 4G >/dev/null 2>../data/star_err3.log <<'G' &
read("verify_star.gp");
Ds = select(D -> isfundamental(D), apply(p -> if (p % 4 == 3, -p, p), primes([5, 20000])));
run(Ds, [5, 7, 11, 13, 17, 19], "../data/star_primes_A.txt");
G
gp -q -s 4G >/dev/null 2>../data/star_err4.log <<'G' &
read("verify_star.gp");
Ds = select(D -> isfundamental(D), apply(p -> if (p % 4 == 3, -p, p), primes([20000, 40000])));
run(Ds, [5, 7, 11, 13], "../data/star_primes_B.txt");
G
wait
