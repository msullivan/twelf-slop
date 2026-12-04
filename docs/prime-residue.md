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

## Signed integer congruence and operations

[Signed congruence](../math/prime-residue-int-congruent.elf) connects
canonical reduction to the original natural congruence relation.
For any signed difference representation `A-B` of an integer,
its residue `R` satisfies `R+B ≡ A (mod P)`. Two signed integers
represented by `A-B` and `C-D) are congruent exactly when
`A+D ≡ C+B (mod P)`, and the checked soundness and completeness
theorems characterize this relation by equality of their canonical
residues. The completeness proof works for any choices of the two
difference representations.

[The signed arithmetic bridge](../math/prime-residue-int-hom.elf)
proves that reducing the `int` sum, product, or negation of inputs
agrees with the corresponding canonical operations at any positive
modulus. At a prime modulus it also preserves the unit. The
multiplication proof expands each integer product into the difference
of two natural cross-product sums and applies the signed balance
law. A query checks that negative two times three reduces to four
modulo five, as does three times three.

Load signed congruence after signed normalization. Load the arithmetic
bridge after signed congruence, `math/vandermonde-sum.elf`,
`math/binomial-pointed.elf`, `math/prime-frobenius.elf`, and
`math/rat-laws-int.elf`.

## Euler's half-power signs

[The half-power proof](../math/prime-euler-sign.elf) computes
`H = (P-1)/2` for every prime `P > 2`. For every positive
canonical residue `A`, it returns a proof that `A^H` is congruent
to one or negative one. The signs are mutually exclusive. The
proof uses Fermat's theorem and factors the difference between
a square and one. A query computes the negative sign of two
modulo five.

[The square case](../math/prime-euler-square.elf) proves that any
base congruent to the square of a nonzero canonical residue has
the positive sign. It uses the product law for natural powers.
The converse is checked in the full criterion below.

Load the half-power proof and then the square case after
`math/fermat-little.elf`.

## Wilson's theorem

[Wilson's theorem](../math/wilson.elf) proves that `(P-1)!`
is congruent to negative one for every prime `P`, and
therefore that `P` divides `(P-1)!+1`. The converse reconstructs
a primality witness from the divisibility assertion for any
`P ≥ 2`. A proper trial divisor would divide both the factorial
and its successor and hence would divide one.

For the forward direction, [the range](../math/wilson-range.elf)
enumerates each residue from two through `P-2` exactly once.
[The interior lemmas](../math/wilson-interior.elf) show that inverses
stay in that range and that none of these residues is its own
inverse. [List deletion](../math/wilson-pairing.elf) and
[closure preservation](../math/wilson-closure.elf) allow an inverse
pair to be removed without losing the inverse of any remaining
element. [The product proof](../math/wilson-product.elf) removes
these pairs recursively to obtain product one. Including the two
endpoint units leaves negative one. The prime two is handled
directly. A query checks that five divides `4!+1`.

After `math/prime-euler-sign.elf`, load `math/wilson-pairing.elf`,
`math/wilson-closure.elf`, `math/wilson-interior.elf`,
`math/wilson-product.elf`, `math/wilson-range.elf`, and
`math/wilson.elf` in that order.

## Monic polynomial root bound

[Monic polynomials](../math/prime-polynomial.elf) store their lower
coefficients as naturals and use the implicit leading coefficient
one. Horner evaluation gives a natural value, which represents
evaluation in the prime field upon reduction. Synthetic division
at a natural `R` constructs a monic quotient `Q` of one lower degree.
The checked identity
`P(X)+R Q(X) = X Q(X)+P(R)` holds before modular reduction.

[The root bound](../math/prime-polynomial-roots.elf) proves that
a monic degree-`D` polynomial with a list of `N` distinct canonical
roots modulo a prime satisfies `N ≤ D`. After deflating at one root,
Euclid's lemma shows that every other distinct root is a root of
the quotient. The degree-zero case is the constant polynomial one.
A query checks the two roots of `X²+2` modulo three.

Load `math/prime-polynomial.elf` after `math/binomial-eval.elf`,
`math/binomial-pointed.elf`, and `math/vandermonde-sum.elf`.
Load `math/prime-polynomial-roots.elf` after that file and
`math/wilson-interior.elf`.


## Euler's criterion

[Squaring on the lower half](../math/prime-euler-injective.elf)
is injective on the positive residues one through `H=(P-1)/2`.
For two such residues, equality of their squares makes the prime
divide the product of their difference and sum. Their sum is
positive and below the modulus, so their difference is divisible
by the modulus and the two representatives are equal.
[The enumeration](../math/prime-euler-enumerate.elf) therefore
produces `H` distinct canonical squares.

[The full criterion](../math/prime-euler-converse.elf) proves that
a positive half-power sign gives a canonical square root in the
lower half. Each enumerated square is a root of the degree-`H`
polynomial `X^H+(P-1)`, as is any positive-sign residue. If such a
residue were absent from the enumeration, it would give `H+1`
distinct roots, contradicting the degree bound. Thus the
classification computes a square root in the positive branch.
In the negative branch, `fp-euler-minus-excludes-square` proves
that any proposed positive canonical square root is impossible.
The classification covers all positive canonical residues modulo
every prime greater than two. A query classifies one and two
modulo three and extracts the root of one.

Load the injection, enumeration, and converse in that order after
`math/prime-polynomial-roots.elf` and `math/prime-euler-square.elf`.

## Constructing a nonsquare

[The nonsquare construction](../math/prime-nonsquare.elf) returns
a positive canonical nonsquare for each prime `P > 2`. A list of
`H = (P-1)/2` numbers misses at least one of the first `H+1`
positive naturals. The search deletes a member when its largest
candidate occurs, and otherwise returns the absent candidate.
Applied to the list of lower-half squares, it gives a bounded
candidate with negative Euler sign. The certificate excludes any
positive canonical square root. A query computes two modulo three.

Load this file after `math/prime-euler-converse.elf`.

The nonsquare supplies the polynomial parameter for the checked
[quadratic finite field extension](quadratic-field.md).
