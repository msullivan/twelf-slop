# Number of Euclidean divisions

[math/gcd-complexity.elf](../math/gcd-complexity.elf) refines the
[Euclidean gcd derivation](../math/gcd.elf) with a count of division steps.
The terminal zero-divisor case costs zero, and every other case costs one
plus the cost of the recursive derivation. This measures calls to division
in the Euclidean algorithm. The cost of an individual division depends on
its implementation.

- `nat-gcd-steps-witness` returns a gcd, a checked Euclidean derivation, and its
  count for every pair of closed natural numbers. `nat-gcd-steps-unique`
  shows that two derivations for the same operands have the same count.
- `nat-gcd-cost-fibonacci` proves that if `A > B` and the Euclidean derivation
  takes `N` divisions, then `B` and `A` are at least the corresponding
  entries of the minimum pair. The pair for zero divisions is `(0, 1)`.
  For one or more divisions the pair starts at `(1, 2)` and advances
  by keeping the larger entry and appending the sum. For `N >= 1` these
  are Fibonacci numbers `F[N + 1]` and `F[N + 2]`, with `F[0] = 0` and
  `F[1] = 1`.
- `nat-gcd-cost-fibonacci-any` proves the same lower bound on the second
  operand `B` for arbitrary initial operand order. Once a division has
  occurred, the next pair is strictly ordered by the remainder bound.
- `nat-gcd-fib-witness` constructs the minimum pair for each `N`.
  `nat-gcd-fib-realized` constructs a gcd derivation having exactly `N`
  divisions on that pair, with the larger operand first and gcd equal to
  one. The bounds for strictly ordered inputs are therefore attained
  at every count.

The proof uses the division range to show that a nonterminal step replaces
`(A, B)` with `(B, R)` where `R < B`. If `A >= B > 0`, the quotient is
positive, so reconstruction gives `A >= B + R`. Applying those inequalities
backward from the checked zero- and one-step cases yields the Fibonacci
bounds. For the attaining pairs, the sum of two consecutive entries divided
by the larger one has quotient one and remainder equal to the smaller one.
The last division is `2 / 1` with zero remainder.

Two queries check gcd one and division counts of three for `(5, 3)` and four
for `(3, 5)`. The module loads after `nat.elf`, `prime.elf`, `euclid.elf`,
and `gcd.elf`.
