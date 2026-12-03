# The binomial count used in Sylow's first theorem

For a prime `p`, `sy-binomial-scale` proves
(inom{pm}{pk}equivinom{m}{k}pmod p) for natural `m` and `k`.
The coefficient is zero when its weight is larger than its length, so the
theorem includes out-of-range weights.

The inductive step separates one block of `p` positions and expands its
contribution using the checked Vandermonde sum. Terms with left weight
greater than `p` have zero coefficient. Terms with positive left weight
less than `p` are divisible by `p`, using `fp-middle-binomial`.
The two remaining terms use left weight zero and left weight `p`.
Those terms give the two summands in the smaller Pascal recurrence.

`sy-sylow-subset-congruence` iterates the one-block congruence along a
power derivation to obtain (inom{p^a m}{p^a}equiv mpmod p).
`sy-sylow-subset-count` compares the two canonical division remainders.
It supplies a positive remainder witness for the binomial count whenever
the multiplicity `m` has a positive remainder modulo `p`.
This is the arithmetic input for selecting a prime-free orbit in the
group action on subsets of size `p^a`.

Load `math/sylow-binomial-convolution.elf` after the checked Vandermonde
sum, modular arithmetic, and `math/prime-frobenius.elf`. Then load
`math/sylow-binomial.elf`, which also uses the multiplication reassociation
lemma from `math/crt-general.elf`.
