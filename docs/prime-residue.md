# Residue fields modulo a prime

The canonical representative of a class modulo a positive natural
`P` is a natural strictly below `P`. In
[canonical residue arithmetic](../math/prime-residue.elf),
`fp-reduce P A R` witnesses both `R < P` and the existing natural
congruence `R ≡ A (mod P)`. The division witness computes a
representative for every natural, and two congruent inputs have
equal canonical representatives. The checked `fp-add` and
`fp-mul` operations compute canonical sums and products. Each
operation respects congruence in both inputs and has a unique
output.

[The ring laws](../math/prime-residue-laws.elf) prove commutativity
and associativity of both operations, distributivity, the additive
and multiplicative unit laws, annihilation by zero, and additive
cancellation. The zero and one laws for elements use their
canonical bounds. Zero is in range for every positive modulus.
One is in range for every prime modulus and is distinct from zero
by the natural number constructors.

[The field development](../math/prime-residue-field.elf) computes
the unique additive negative below any positive modulus. For every
primality witness for `P` and every natural `0 < A < P`,
`fp-prime-coprime` proves that `A` and `P` have gcd one, and
`fp-inverse-build` constructs a bounded multiplicative inverse.
`fp-inverse-unique` proves uniqueness. The proof uses the existing
bounded CRT inverse and excludes the case where the gcd is `P`
by showing a positive multiple of `P` cannot be below `P`.
`fp-zero-product` uses Euclid's lemma to return a zero factor of a
product that reduces to zero. The example computes that the inverse
of three modulo five is two.

[Signed integer normalization](../math/prime-residue-int.elf)
maps the existing `int` syntax to its unique bounded representative.
Zero maps to zero. A positive integer uses natural congruence, and
a negative integer maps to the checked additive negative of the
reduced magnitude. The negative case therefore witnesses that the
signed result plus the magnitude reduces to zero. A query reduces
negative six modulo five to four.

Load the canonical arithmetic, ring laws, and field development in
that order after `math/crt-modular.elf`. Load signed normalization
after those files and `math/int.elf`.
