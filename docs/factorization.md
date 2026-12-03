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
