# Binary greatest common divisor

[math/gcd-binary.elf](../math/gcd-binary.elf) implements Stein's algorithm
on Peano naturals. A zero operand ends the computation. The algorithm
halves both even operands and doubles the recursive result, halves only
the even operand when the parities differ, and replaces the larger of
two unequal odd operands by half their difference. Equal odd operands
end the computation. Each recursive rule counts as one reduction.

`nat-stein-witness` constructs a binary gcd result, a derivation, and a
reduction count for every pair of closed natural numbers. The proof
checks that the sum strictly decreases in every recursive branch and
that the count is at most the original sum. The checked examples give
gcds of 4, 3, and 2 for `(0, 4)`, `(9, 6)`, and `(12, 10)`, with reduction
counts of 0, 2, and 4.

[math/gcd-binary-correct.elf](../math/gcd-binary-correct.elf) proves that
binary and [Euclidean gcd](../math/gcd.elf) agree. For every pair of binary
and Euclidean derivations on the same operands, `nat-stein-agreement`
produces an equality of the results. `nat-stein-euclidean` constructs a
Euclidean derivation with the binary result. A mixed-parity step preserves
common divisors because an odd common divisor of a double also divides
the half. This uses the checked prime-product lemma for the prime two.
The odd subtraction steps also use preservation of divisibility under
sums and differences. For the even-even step, doubling the operands
scales both a common-divisor witness and the Bézout identity, which gives
the equivalence by mutual divisibility.

[math/gcd-binary-cost.elf](../math/gcd-binary-cost.elf) proves a stronger
bound. If both inputs `A` and `B` are positive and a run makes `N`
reductions, `nat-stein-positive-log-bound` constructs a witness of
`2^N <= A * B`. Every recursive pair has positive operands and product
at most half that of the preceding pair. The result bounds the number of
reductions. The representation and individual arithmetic operations
determine the cost of a reduction.

Load the binary algorithm after `gcd-complexity.elf`, the correctness
module after the binary algorithm and `prime-product.elf`, and the cost
module after correctness.
