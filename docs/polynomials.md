# Polynomial long division

[The dense polynomial template](../templates/polynomial.gelf) uses
length-indexed coefficient vectors ordered by decreasing exponent. A divisor
consists of a nonzero leading coefficient and its remaining coefficients. A
degree-`d` divisor has exactly `d` lower coefficients. The dividend can have
leading zeros. The quotient is padded to the same width as the dividend and the
remainder to width `d`.

The algorithm starts with a zero remainder and reads one dividend coefficient
at a time. It multiplies the current remainder by the variable, adds the next
coefficient as a constant, and cancels the leading term with a multiple of the
divisor. The multiplier is the next quotient coefficient. This also handles a
nonzero constant divisor, for which the remainder has width zero.

Twelf checks termination and totality of the algorithm and construction of a
coefficientwise identity for every digit. With old remainder `r`, input
coefficient `a`, divisor `b`, quotient digit `q`, and new remainder `s`, the
certificate witnesses `Xr + a = qb + s`. The leading coefficient is checked by
the factor operation and each lower coefficient by a product, a sum, and an
equality witness. The symbolic proof below combines the local identities into the usual
division equation. The index of the remainder certifies its degree bound.

The template parameterizes multiplication, subtraction, and factorization of
a field element by a nonzero field element. The latter two operations return
witnesses of their defining equalities. Coefficient equality may come from a
setoid field, so the intermediate sums and products need not be the exact
representatives of known coefficients.

[The checked instance](../instances/polynomials.elf.in) uses the two-element
field and checks division of `X³ + X + 1` by `X + 1`, yielding quotient
`X² + X` and remainder `1`. Load its generated signature after
`math/nat.elf` and `build/algebra.elf`.

## Euclidean algorithm

[The Euclidean template](../templates/polynomial-gcd.gelf) adds a decidable
coefficient-zero test. It strips leading zeros with evidence of their
equality to zero and returns the new width together with a proof that it
did not grow. Each Euclidean step divides by a normalized nonzero divisor
and normalizes the remainder. If a divisor has width `d + 1`, the next
divisor has width at most `d`. Twelf checks the decreasing width bound
and totality on all pairs of input vectors, including pairs containing zero.

The output carries a transcript of each division and normalization. On
termination it returns the normalization of the last dividend. Its
instance checks that the algorithm returns `X + 1` on inputs
`X³ + 1` and `X² + 1`. The same example checks production of its
Bézout identity and two symbolic quotient witnesses.

## Rational coefficients

[The rational instance](../instances/polynomials-rational.elf.in)
instantiates both templates with the field of fractions. Its subtraction
and division adapters use the checked rational laws and return an
equality witness between fraction representatives. A query certifies
division of `2X + 4` by `2`; it accepts the unreduced quotients
`2/2` and `4/2`. Load the generated rational signature after
`math/rat-laws-distribute.elf` and `build/rational-field.elf` along
with their dependencies.

## Division equations and the extended Euclidean algorithm

[The correctness template](../templates/polynomial-symbolic.gelf) interprets
a coefficient vector in a symbolic polynomial language with an indeterminate,
coefficient injection, and commutative-ring operations. Its equality
judgment has rules for ring equations, valid coefficient equations supplied by
the field, the positional value of vectors, and the interpretation of powers.
The proof constructs equality derivations using those rules.

Twelf checks that a division transcript starting at zero yields a proof of
`a = qb + r`. The induction interprets each quotient digit at its corresponding
power of the indeterminate and combines it with the quotient of the suffix.
The same template proves that deleting leading zero coefficients preserves the
polynomial.

The extended algorithm returns symbolic coefficient expressions `u` and `v`
with a Bézout proof `g = ua + vb`, together with quotient expressions
witnessing that `g` divides both original inputs. The Bézout recursion uses
the equation `a = qb + r` to turn coefficients `s` and `t` in
`g = sb + tr` into `t` and `s − tq` for the original pair. The
maximality theorem constructs a quotient for every certified common divisor
of both inputs into `g`, using the returned Bézout identity. These guarantees
are symbolic ring equations. The algorithm does not expand the witnesses into
dense coefficient arrays or normalize the gcd to be monic.

## Evaluation, remainders, and linear factors

`templates/polynomial-evaluation.gelf` defines positional evaluation of dense
vectors and of every expression in the symbolic polynomial language. The
most significant coefficient comes first. The power on its term equals the
length of the remaining coefficient vector. Empty and zero-padded vectors
are valid inputs.

`templates/polynomial-evaluation-sound.gelf` proves uniqueness of evaluation up
to coefficient equality and preservation of evaluation by every symbolic
equality constructor. In the rational instance, the equality is
cross-product equality on fraction representatives.

`templates/polynomial-factor.gelf` proves the remainder theorem
(`poly-*-remainder-value`). For any original long-division transcript with
monic divisor `[1, -a]`, the coefficient of its width-one remainder equals the
dividend's evaluation at `a`. `poly-*-linear-divide` computes the padded
quotient, remainder coefficient, evaluation, and equality certificate.

The two directions of the factor theorem are `poly-*-linear-root-factor` and
`poly-*-linear-factor-root`. The forward direction uses the long-division
quotient and erases its zero remainder in the symbolic equality. The reverse
direction accepts any symbolic quotient and uses evaluation soundness and
multiplication by zero. Both are instantiated in the generated F2 and
rational signatures. Their generic interface assumes effective commutative
ring operations respecting coefficient equality, a nonzero unit, and the
existing total coefficient division operation used by long division. The
proofs do not require a test for general coefficient equality or a
no-zero-divisors law.

`templates/polynomial-deflate.gelf` inspects the first two digits of the
linear-division transcript. The first quotient digit equals zero, and the
second equals the leading dividend coefficient. For nonconstant input with
a nonzero leading coefficient and a certified root, the result is a
symbolic factorization whose quotient has one fewer coefficient and still
has a nonzero leading coefficient.

`templates/polynomial-root-count.gelf` proves the distinct-root bound over
the same two fields. `poly-*-distinct-root-bound` takes a nonzero leading
coefficient, a vector of evaluation certificates, and pairwise apartness
certificates. An apartness certificate for `a` and `b` is a nonzero
coefficient representing `b - a`. The theorem returns a natural-number
proof that the vector length is at most the degree. It removes one root
using the trimmed quotient and uses cancellation by the nonzero linear
factor to transfer every later root to that quotient. The generated F2
signature checks that `x² + x` attains the bound at the two roots 0 and 1.

`templates/polynomial-coefficient-compare.gelf` constructs the coefficient
equality or apartness evidence from the field's zero test on a difference.
It also proves that an apartness certificate and an equality certificate
are contradictory. The rational examples distinguish 1 from 0 and identify
the representatives 1/1 and 2/2.

## Lagrange interpolation

`templates/polynomial-interpolation-arithmetic.gelf` computes dense sums,
scalar multiples, and products by a monic linear polynomial. Each operation
returns an equation in the existing symbolic ring language. A product with a
monic linear polynomial has exactly one additional coefficient slot.

`templates/polynomial-lagrange-cardinal.gelf` constructs the dense cardinal
polynomial for a selected field point `a` and a vector of `k` other points.
For each other point `b`, it multiplies by the linear factor `x − b` and
scales by the inverse of its value at `a`. Apartness certifies that the
normalizing divisor is nonzero. The result has `k + 1` slots and includes
proofs that it evaluates to one at `a` and zero at each other point.

`templates/polynomial-lagrange-interpolate.gelf` implements the Lagrange sum.
For each input position, the algorithm removes exactly that position, builds
its cardinal polynomial, multiplies by the prescribed sample value, and
adds the resulting term to the sum. A checked invariant records which sample
positions are realized by the current partial sum. The theorem
`poly-*-lagrange-interpolate` takes `n` pairwise apart nodes and `n` values
and returns a dense polynomial with `n` coefficient slots, together with
certificates of all the requested evaluations. A nonzero result has degree
less than `n`. Empty input produces the empty zero polynomial.

`templates/polynomial-lagrange-unique.gelf` proves that two width-`n`
polynomials realizing the same `n` samples are coefficientwise equal. Their
coefficientwise difference has all `n` nodes as roots. The root bound rules
out a nonzero leading coefficient, and trimming a zero coefficient preserves
all roots, so the proof repeats down the difference vector. The resulting
coefficientwise equality also gives a symbolic equation and therefore equal
values at every field point. Rational representatives are compared by
cross-product equality.

Both F2 and rational generated signatures instantiate the construction and
uniqueness theorem. The F2 example interpolates the values 1 and 0 at nodes
0 and 1, respectively, to `x + 1`. The rational example interpolates a
single sample by a constant.

## Finite identity and equality tests

`templates/polynomial-identity-test.gelf` checks a width-`w` dense polynomial
on an explicit vector of at least `w` pairwise apart field points. The width
is a coefficient-slot bound, so this is a polynomial of degree at most
`w − 1` when nonzero. The scan stops at the first nonzero evaluation and
returns the node's position and evaluation certificate. If the full scan
finds zeros, the root bound proves that every coefficient is zero in the
field's equality relation. A separate theorem turns this certificate into
a symbolic zero equation and therefore zero evaluation at every field point.

The equality test forms the dense difference of two polynomials of the same
width. It returns coefficientwise equality or a listed node with explicit,
apart evaluations of the original inputs. Both tests are instantiated over
F2 and the rationals. The examples check a nonzero value reached after a
zero at an earlier node, separation of two polynomials, and equality of the
rational constants 1/1 and 2/2.

`poly-*-bounded-equality-test` also accepts two inputs of different widths
within one common bound. It adds only leading zero slots, certifies the
padding equations, and runs the same-width test. A positive result proves a
symbolic equation between the original inputs. A negative result carries
apart evaluations of those original inputs at a listed node. The F2
examples check both results with inputs of different widths, including
comparison with the empty zero polynomial.

## Evaluation isomorphism and multiplication modulo the node polynomial

`templates/polynomial-evaluation-isomorphism.gelf` computes the evaluation
vector of a dense polynomial and retains the evaluation at every listed
node. For `n` pairwise apart nodes, evaluating a width-`n` polynomial and
interpolating the values returns a coefficientwise equal polynomial.
Interpolating `n` values and evaluating the result returns a coefficientwise
equal vector. Both maps respect coefficient equality, including
cross-product equality for rational representatives. The same template
proves that dense addition evaluates to coordinatewise addition.

`templates/polynomial-evaluation-product.gelf` computes dense multiplication
and certifies the symbolic product. `templates/polynomial-node-modulus.gelf`
builds the monic product of all linear factors `x − a` for the listed nodes
`a`. It retains the factor construction and a zero evaluation at each node.

`templates/polynomial-modular-product.gelf` reduces the dense product by the
node modulus using the existing long-division procedure. For `n` nodes, the
remainder has `n` slots, and a certificate retains the quotient, division
transcript, and symbolic identity relating the original product to quotient
times modulus plus remainder. Since the modulus vanishes on the nodes, the
remainder evaluates to the coordinatewise product. On apart nodes, the
remainder and the interpolation of that product are coefficientwise equal.

These theorems are instantiated over F2 and the rationals. The F2 query
checks that `x²` reduces to `x` modulo the product of the factors for nodes
0 and 1 and evaluates at those nodes to the coordinatewise square.

`templates/polynomial-evaluation-constants.gelf` verifies that zero and
one map to the all-zero and all-one vectors. The unit representative pads
the constant polynomial one to the required width. The zero-node case uses
the empty vector and the empty polynomial for both constants.

## Bounds on finite sets of roots of unity

`templates/field-exponent-root-bound.gelf` proves that a finite vector of
pairwise apart field elements with a common positive exponent `e` has at
most `e` entries. The exponent certificate gives a power equal to one at
each entry. The proof constructs the monic degree-`e` polynomial
`x^e − 1`, turns the powers into root certificates, and invokes the
distinct-root bound. No group closure is needed for this lemma.
It applies in particular to an enumeration of a finite multiplicative
subgroup with a certified common exponent. The executable F2 query attains the
bound for exponent one.

`templates/field-exponent-generator.gelf` proves a sufficient condition
for generation. Suppose the powers `g^0, …, g^(e−1)` are pairwise apart
and all have `e`-th power equal to one. Then any field element with
`e`-th power equal to one is equal to one of those powers. The proof
searches the explicit power window. An element apart from the whole
window would produce `e + 1` distinct roots of the degree-`e` binomial.
The list-level theorem returns a power representation for every element
of an enumeration with the same common exponent.

`templates/field-power-laws.gelf` verifies the addition and multiplication
laws for field powers, preservation of a common exponent by taking powers,
and nonvanishing of powers of nonzero elements. In
`templates/field-primitive-window.gelf`, a certificate that `g` has exact
order `e` gives a window of `e` pairwise apart powers, each killed by `e`.
Equality of two powers with indices below `e` would give a smaller
positive unit power by cancellation, contradicting exact order.
`field-*-exact-order-generates` therefore proves generation whenever an
element's certified order equals the list's supplied common exponent.

`templates/field-multiplicative-order.gelf` computes an element's least
positive unit exponent from any supplied positive unit exponent. The scan
stops at the first unit power and keeps apartness certificates for each
smaller positive power. It also proves that the resulting order divides
every killing exponent. A positive remainder after ordinary natural-number
division would give a smaller positive unit power.

`templates/field-order-coprime.gelf` proves that taking a power of a
product agrees with multiplying the two powers. It also proves that
elements with coprime orders `m` and `n` have product of exact order
`mn`. The proof uses Bézout certificates to show that every killing
exponent of the product is divisible by each of `m` and `n`, then by
their product.

`templates/field-order-divisor.gelf` extracts an element of exact order
`d` from an element of order `qd` by taking its `q`-th power. It then
constructs an element whose order is the product of two supplied coprime
divisors of two known orders. This provides the field-side construction
for combining primary factors. The arithmetic and subgroup constructions
below assemble the supplied factors and realize the least common exponent.

`templates/field-least-exponent.gelf` computes the least positive common
exponent from any certified positive common exponent. It records, for
each smaller positive exponent, a listed element whose corresponding
power is apart from one.

`math/nat-primary-split.elf` and `math/nat-primary-lcm.elf` allocate the
full primary factors of a least common multiple to its two inputs. The
result is a product of coprime divisors, one of each input. Together with
exact divisor-order extraction, this lets
`templates/field-subgroup-exponent.gelf` realize the LCM of two member
orders as the order of another subgroup member. A fold over the subgroup
enumeration produces a realized common exponent and hence a generator.

`templates/field-subgroup-pigeonhole.gelf` removes the supplied-exponent
hypothesis. For an enumeration with `n` elements, it maps the first
`n + 1` powers of each member to positions in the enumeration. The finite
pigeonhole theorem gives two different exponents with the same position.
Field cancellation makes their positive difference a killing exponent.
Multiplying these per-member exponents gives a common positive exponent
for the fold. The total theorem `field-*-finite-subgroup-cyclic` therefore
constructs a member, its exact positive order, and a power representation
of each enumerated element from the finite subgroup data alone. The
multiplicative group of F2 is checked by an executable query.

`templates/field-subgroup-cardinality.gelf` proves that the generator's
exact order equals the subgroup cardinality. No member can have order
greater than the cardinality, since pigeonhole would identify two of its
distinct powers below that order. The root bound gives the opposite
inequality for a realized common exponent. The strengthened theorem
`field-*-finite-subgroup-generator` returns the equality certificate
alongside generation.
