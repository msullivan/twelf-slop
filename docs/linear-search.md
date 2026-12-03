# Finite context choices for MALL proof search

A multiplicative conjunction separates the residual context into two
parts. [Context splits](../logic/linear-search-split.elf) assign each
formula occurrence to exactly one part. The result trees retain the
input shape by replacing unassigned leaves with empty contexts.
`ll-split-rejoin` proves that joining the two parts recovers the input
modulo exchange. `ll-split-back` transports a split backwards along
context equality. In particular, `ll-split-from-eq` finds a concrete
split given any equality to a join of the desired parts.

[Finite enumeration](../logic/linear-search-splits.elf) recursively
builds the Cartesian product of both children's partition lists.
`ll-splits-enumerate` is total on context trees, and
`ll-splits-complete` returns a position for every split in the
computed list. Every entry itself contains the split witness. This
gives finite, exhaustive tensor context choices even when the
original derivation regrouped the context before applying its rule.

Load `linear.elf`, `linear-context.elf`, `linear-search-split.elf`,
and `linear-search-splits.elf` in that order. All totality statements
use the empty world.
