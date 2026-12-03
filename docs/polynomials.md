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
equality witness. Induction over the digit sequence gives the usual division
identity by Horner's rule. The checked certificate presents it as a chain of
local identities rather than an equality between two separately expanded
polynomials. The index of the remainder certifies its degree bound.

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
`X³ + 1` and `X² + 1`. An internal proof of the universal divisibility
property and a Bézout coefficient computation remain open.

## Rational coefficients

[The rational instance](../instances/polynomials-rational.elf.in)
instantiates both templates with the field of fractions. Its subtraction
and division adapters use the checked rational laws and return an
equality witness between fraction representatives. A query certifies
division of `2X + 4` by `2`; it accepts the unreduced quotients
`2/2` and `4/2`. Load the generated rational signature after
`math/rat-laws-distribute.elf` and `build/rational-field.elf` along
with their dependencies.
