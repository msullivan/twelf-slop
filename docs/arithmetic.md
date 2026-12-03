# Arithmetic

## Natural numbers

[math/nat.elf](../math/nat.elf) represents Peano naturals with zero
`nat/z` and successor `nat/s`. The three judgments `nat-eq`, `nat-le`,
and `nat-lt` express equality, weak order, and strict order.

`nat-add M N P` and `nat-mul M N P` witness the sum or product
respectively. Twelf checks that each pair of operands has a result and
that any two derivations for those operands have equal results.
`nat-add-right-zero`, `nat-add-right-succ`, `nat-add-comm`, and
`nat-add-assoc` verify the right identity, compatibility with successor
on the right, commutativity, and associativity of addition. All proofs use
empty worlds. In particular, their totality is over closed Peano numerals
and closed derivations.

## Integers and rationals

[math/int.elf](../math/int.elf) represents integers by a zero constructor
and signed nonzero magnitudes. The constructor argument is the predecessor
of the absolute value. Twelf checks totality of negation, addition, and
multiplication. It also checks that negation is involutive and that adding
an integer to its negation yields zero.

[math/rat.elf](../math/rat.elf) represents a rational by an integer numerator
and a strictly positive denominator, stored by predecessor. Equality
`rat-eq` compares cross products. Reflexivity is checked given a
multiplication derivation, which exists by totality of integer multiplication.
Symmetry is checked for every equality derivation. Addition, multiplication,
and negation on fractions are total. Reciprocal is defined for both nonzero
signs, and taking the reciprocal twice returns the original fraction.
Fractions are kept unreduced. The development still needs transitivity of
cross-product equality and compatibility of equality with arithmetic before
it can be used as a verified field instance.

## Division and primality

[math/prime.elf](../math/prime.elf) computes quotient and remainder by a
positive divisor. A countdown records how many successor steps remain
before the remainder reaches the divisor's predecessor. Twelf checks
totality and verifies two invariants of every division derivation.
`nat-divmod-range` proves that the remainder plus the countdown is the
divisor's predecessor. `nat-divmod-value` proves that the quotient times
the divisor plus the remainder is the dividend.

`nat-divides` and `nat-nondivides` use zero and positive remainder,
respectively. `nat-prime` checks that a candidate is at least two and
that division by each natural from two through its predecessor has
positive remainder. Exact-solution queries serve as certificates for
2, 3, and 5. The infinitude of primes remains open in this development.
