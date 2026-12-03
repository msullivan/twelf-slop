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

## Exhaustive last-rule choices

[Context shape](../logic/linear-search-shape.elf) distinguishes empty
contexts, singleton contexts, and contexts with at least two
occurrences. The classification is invariant under context equality.
[Backward rule choices](../logic/linear-search-rule.elf) pair a
principal occurrence with a logical rule and its finite list of
premises. A tensor choice includes a split witness. The checked
soundness theorem reconstructs a cut-free proof from a choice and
proofs of its premises. The converse removes any final exchange steps
and transports the choice and premise proofs to the given tree.

The [occurrence enumerator](../logic/linear-search-occurrences.elf)
visits every leaf that carries a formula. The [branch enumerator](../logic/linear-search-branches.elf)
tests the terminal rules, tries both additive disjuncts, and enumerates
all tensor splits. `ll-branches-complete` extracts, from any cut-free
proof, an entry in the computed branch list together with proofs of
its premises. This is a finite single-step search interface.

Load the shape, rule, occurrence, and branch files after the split
enumerator, in the order shown above.
