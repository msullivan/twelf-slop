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
