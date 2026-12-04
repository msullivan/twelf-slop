# Solvability of finite p-groups

For any checked finite runtime group of order (p^e) with (p) prime,
the (e)-th derived subgroup consists of the identity alone. The bound
also covers the group of order one, whose derived series starts with
the trivial group.

- `math/runtime-group-derived.elf` defines `rps-derived G d x`, a
  membership witness for the (d)-th derived subgroup. Depth zero
  includes every group element. At positive depth the relation starts
  with commutators of elements from the preceding depth and closes
  under identity, products, and inverses.
- `math/runtime-group-derived-quotient.elf` proves that quotient projection
  preserves membership at every derived depth. It maps each part of a
  membership proof through the checked multiplication and unit laws.
- `math/runtime-group-solvable.elf` proves `rps-finite-p-solvable`.
  Given the runtime group, prime, exact prime-power order, and an
  arbitrary derived membership proof at depth (e), it returns the
  identity from the group algebra and equality of the member's
  ordinal to that identity.

The proof uses the checked central quotient tower. With one step
removed, the tail tower forces the image of each operand in a
generating commutator to be the identity. Such operands lie in the
central kernel of the first projection, so their commutator is the
identity. Induction through products and inverses gives the same
conclusion for the whole derived subgroup. The terminal tower has a
one-element carrier. The theorem gives an upper bound on derived
length.
