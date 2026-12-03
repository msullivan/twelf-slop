# Quadratic finite field extensions

For every prime `P > 2`, the construction chooses a positive
canonical nonsquare `D` and represents a field element by a pair
`(A,B)` of canonical residues. The pair denotes `A+B T` with
`T²=D`. The modulus and radicand are explicit inputs to the
arithmetic. A field parameter records primality and the nonsquare
certificate. The arithmetic itself defines a ring for any positive
modulus and any given radicand.

[Canonical pair arithmetic](../math/quadratic-field.elf) computes
sums coordinatewise. The product of `(A,B)` and `(C,E)` has
coordinates `AC+D BE` and `AE+BC`, each reduced modulo `P`.
Both operations produce bounded coordinates and have unique results.
[The ring laws](../math/quadratic-field-laws.elf) check associativity,
commutativity, distributivity, both identities, and existence of
additive inverses. These proofs interpret [natural semiring
expressions modulo the base modulus](../math/residue-expressions.elf)
and reuse [exact coordinate equations](../math/quadratic-field-equations.elf).

[The norm proof](../math/quadratic-field-norm.elf) shows that
`A²-D B²` is nonzero whenever the canonical pair is nonzero and
`D` is a nonsquare in the prime field. If `B` is zero, a vanishing
norm would make the positive square `A²` vanish. If `B` is
positive, a vanishing norm would make `(A/B)²=D`. The
[inverse algorithm](../math/quadratic-field-inverse.elf) scales the
conjugate `(A,-B)` by the inverse norm. It verifies the product
with the original pair is one and proves uniqueness of canonical
multiplicative inverses. Its modular expression identities are in
[the inverse equations](../math/quadratic-field-inverse-equations.elf).

[The base-field embedding](../math/quadratic-field-embedding.elf)
sends `A` to `(A,0)`, preserves addition and multiplication, and
is injective. The extension's zero and one are distinct. The
generator `(0,1)` squares to `(D,0)`. A query constructs the
extension with `P=3` and `D=2` and computes the inverse of the
generator as twice the generator.

The nonsquare construction applies to odd prime moduli. For the
prime two, the separate construction below uses `T²+T+1`.

Load `math/residue-expressions.elf` after
`math/binomial-eval-sound.elf` and `math/prime-residue.elf`. After
that file and `math/prime-nonsquare.elf`, load
`quadratic-field.elf`, `quadratic-field-equations.elf`,
`quadratic-field-laws.elf`, `quadratic-field-inverse-equations.elf`,
`quadratic-field-norm.elf`, `quadratic-field-inverse.elf`, and
`quadratic-field-embedding.elf` from `math/` in that order.

## Cardinality

[Ranking and unranking](../math/quadratic-field-cardinality.elf)
give a constructive bijection between the bounded coordinate pairs
and the interval of naturals below `P²`. Ranking sends `(A,B)`
to `P*A+B`, while quotient and remainder recover the coordinates.
The two totality theorems build witnesses of the same relation,
and the two uniqueness theorems determine either side from the
other. Thus the field constructed for an odd prime `P` has exactly
`P²` elements. A query ranks `(2,1)` at modulus three as seven and
then recovers the original pair. Load this signature after
`math/quadratic-field.elf` and `math/prime-euler-injective.elf`.


## The characteristic-two extension

[The four-element field](../math/field-four.elf) has the four
constructors `0`, `1`, `T`, and `1+T`. Its tables use
coordinatewise addition and the reduction rule `T²=1+T`.
Twelf checks totality and uniqueness of both operations,
commutativity, associativity, distributivity, the identities,
additive inverses, and multiplicative inverses for the three
nonzero elements. It also checks `T²+T+1=0`. Here each element
is its own additive inverse, and the two elements `T` and
`1+T` are multiplicative inverses of each other.

[The embedding of the prime field](../math/field-four-embedding.elf)
maps the two canonical residues modulo two to the two constants.
It is total on those residues, injective, and preserves their
checked residue addition and multiplication. Load
`math/field-four.elf` after `math/wilson-pairing.elf`, and
`math/field-four-embedding.elf` after that file and
`math/prime-residue.elf`.

## Independence of the nonsquare choice

For two nonsquare radicands `D1` and `D2` over the same odd
prime field, [the radicand proof](../math/quadratic-field-radicands.elf)
constructs a positive canonical scale `C` such that
`D2*C²=D1`. The quotient `D1/D2` has positive Euler sign, since
the half powers of both nonsquares are negative one. Euler's
criterion supplies its square root.

[The isomorphism](../math/quadratic-field-isomorphism.elf) maps
`(A,B)` to `(A,B*C)`. The map preserves addition and multiplication
and fixes every embedded prime-field element. The scale inverse
gives the reverse map, and both round trips return the original
canonical pair. The development constructs a reverse isomorphism
as well and verifies the reversed radicand equation. This compares
every pair of checked nonsquare parameters for the fixed odd prime.
A query constructs the maps between radicands three and two
modulo five, with forward scale two and inverse scale three.

Load `math/quadratic-field-radicands.elf` after
`math/quadratic-field-norm.elf`. Load
`math/quadratic-field-isomorphism.elf` after the radicand proof and
the quadratic inverse laws.

## Trace and norm

`fp2-conjugate-build` constructs the conjugate `(A,-B)` of a canonical
pair. `fp2-trace-build` computes the trace `A+A` and
`fp2-trace-conjugate` identifies its embedding with the sum of the
pair and its conjugate. Trace preserves addition. The norm is the
base-field residue whose embedding equals the product of the pair
and its conjugate. `fp2-norm-coordinates` proves the explicit formula
`N+D B²=A²` in base-field arithmetic. On an embedded field element
`A`, trace doubles it and norm squares it. For a nonsquare parameter
over an odd prime, a canonical pair has norm zero exactly when it is
the zero pair.
[Trace, norm, and their coordinate formulas](../math/quadratic-field-trace-norm.elf)

Conjugation preserves multiplication, and `fp2-norm-multiplicative`
proves that the norm of a product is the product of the norms. The proof
regroups the four quadratic factors using the existing ring laws.
A query checks the trace and norm of `1+T` and `T` at modulus three
and radicand two, and verifies the norm of their product.
[Multiplicativity and example](../math/quadratic-field-trace-norm-product.elf)

In the four-element field, conjugation is Frobenius squaring. For
`A+B T`, the trace is `B` and the norm is `A+B+A B` in the field
with two elements. Twelf checks the sum and product with the conjugate,
the doubling and squaring formulas on the embedded base field, trace
additivity, norm multiplicativity, and that norm zero occurs only at
zero.
[Characteristic-two trace, norm, and Frobenius](../math/field-four-trace-norm.elf)

## Quadratic powers and binomial evaluation

`fp2-power-build` computes powers by repeated quadratic multiplication.
The binomial evaluator interprets symbolic semiring expressions in the
quadratic pair ring, including Horner and monomial evaluations of
coefficient rows. `qf-eq-sound` proves that symbolic semiring equations
evaluate to equal pairs for canonical atom values and any modulus at
least two.
[Quadratic powers](../math/quadratic-field-power.elf) ·
[Binomial evaluation](../math/quadratic-field-binomial-eval.elf) ·
[Soundness](../math/quadratic-field-binomial-sound.elf)

`qf-frobenius-add` proves that the prime power preserves addition
of canonical quadratic pairs. The proof interprets the checked
binomial equation in the quadratic ring, uses prime divisibility
to remove the interior coefficients, and evaluates the two unit
endpoint coefficients as the pure powers.
[Additivity of the prime power](../math/quadratic-field-frobenius-add.elf)

`fp2-frobenius` takes a canonical pair and a certified nonsquare
parameter at an odd prime `P`. It returns a single pair representing
both the power `X^P` and the conjugate. Fermat's theorem fixes the
embedded base residues. Euler's nonsquare certificate and `T²=D`
give `T^P=-T`. Additivity and the power rule for products then assemble
the two coordinates.

`fp2-trace-frobenius` verifies `X+X^P` is the embedded trace, and
`fp2-norm-frobenius` verifies `X^(P+1)` is the embedded norm. A query
checks `(1+T)^3=1+2T` and `(1+T)^4=2` at modulus three and radicand two.
Load the power, binomial evaluation, binomial soundness, Frobenius
additivity, Frobenius power, and Frobenius signatures in the order given
in `sources.cfg`.
[Constants and generator powers](../math/quadratic-field-frobenius-powers.elf) ·
[Frobenius, trace, and norm](../math/quadratic-field-frobenius.elf)
