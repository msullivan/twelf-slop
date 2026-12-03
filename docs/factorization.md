# Prime factorization

In [math/factorization.elf](../math/factorization.elf),
`nat-prime-factorization N` is a certificate that the positive natural
`N` is a product of primes. One has the empty product. Each nonempty
certificate supplies a prime, a multiplication derivation, and the
factorization of the quotient. Reading the constructors from outermost to
innermost gives the factors with multiplicity.

Twelf checks `nat-prime-factorization-total` for every closed positive
natural. The proof uses an existing prime divisor certificate and shows
the quotient by that divisor is positive and strictly smaller than the
original number. A table maintains certificates for every smaller
positive natural, providing the strong induction hypothesis without
requiring Twelf to check arithmetic termination directly.

Load this file after [math/gcd.elf](../math/gcd.elf).

## Uniqueness up to permutation

[math/factorization-unique.elf](../math/factorization-unique.elf) proves
`nat-prime-factorization-unique`. Given any two certificates for the
same closed positive natural, it constructs a permutation witness.
The permutation relation compares prime values and preserves their
multiplicities. The multiplication and primality derivations may differ.

For each head prime in the first certificate, Euclid's lemma locates the
same prime in the second certificate. Removing this occurrence produces
a factorization of the quotient, and uniqueness of exact division
identifies it with the quotient of the first certificate. The proof then
recurs on the remaining factors. Load this file after
[math/prime-product.elf](../math/prime-product.elf) and
[math/factorization.elf](../math/factorization.elf).
