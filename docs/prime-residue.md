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

## Binomial coefficients of prime degree

[Pointed binomial counting](../math/binomial-pointed.elf) proves
`(K+1) C(N+1,K+1) = (N+1) C(N,K)` by induction using Pascal's
recurrence. The proof includes weights above the length, where
the coefficient vanishes. [Prime-degree coefficients](../math/prime-binomial.elf)
uses that identity and Euclid's lemma to prove that `P` divides
`C(P,K)` whenever `P` is prime and `0 < K < P`.
The alternate factor from Euclid's lemma would force the positive
weight itself to be a multiple of `P`, contrary to its bound.
A query checks the coefficient of weight three for degree five.
Load these two files after the field development and `math/binomial.elf`.

## Frobenius and Fermat's little theorem

[The natural evaluator](../math/binomial-eval.elf) computes the value
of expressions in the symbolic binomial signature.
[Its soundness theorem](../math/binomial-eval-sound.elf) proves that
both sides of any checked semiring equation have equal natural
values. This includes both the Horner representation and the sum
of monomials used in the binomial expansion.

[The Frobenius congruence](../math/prime-frobenius.elf) uses the
binomial expansion, the two endpoint coefficients equal to one,
and the divisibility of the middle coefficients to prove
`(A+B)^P ≡ A^P+B^P (mod P)` for any naturals `A` and `B` and
every primality witness for `P`.

[Fermat's little theorem](../math/fermat-little.elf) applies Frobenius
to `A+1` and proves `A^P ≡ A (mod P)` by induction on the natural
input `A`. For inputs coprime to `P`, modular cancellation gives
`A^(P-1) ≡ 1 (mod P)`. This applies in particular to all nonzero
canonical residues. A separate theorem shows that modular powering
at exponent `P` actually returns the canonical representative of
the base. A query checks Fermat's congruence for two modulo three.

Load the evaluator and its soundness theorem after
`math/binomial-semiring.elf`, `math/crt-modular.elf`, and
`math/binomial-pointed.elf`. Load `math/prime-frobenius.elf` after
those files and `math/prime-binomial.elf`, then load
`math/fermat-little.elf`.
