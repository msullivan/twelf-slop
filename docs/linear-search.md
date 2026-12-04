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

## Decision procedure

[`ll-decide`](../logic/linear-search-complete.elf) is total on every
closed sequent. It starts with one more unit of fuel than the
sequent's formula weight. It returns either a cut-free derivation or
a refutation certificate for the input context.

The [bounded search](../logic/linear-search-decision.elf) traverses
every branch and collects premise results. It can assemble a proof
when every premise of a branch succeeds. If no branch succeeds, its
failure trace contains at least one failed premise for each branch.
This version explores the entire finite tree, so its runtime can grow
quickly on larger sequents.

The [refutation theorem](../logic/linear-search-refutation.elf)
matches any purported cut-free proof against a branch in the trace.
The branch's failed premise also has a purported proof. Strict
decrease of context weight gives sufficient fuel for that premise,
so recursion on fuel eventually derives an inhabitant of the empty
family `ll-search-absurd`. `ll-refutation-apply` exposes this
contradiction for cut-free derivations. `ll-refutation-with-cut`
first eliminates cuts and then applies the same refutation.

The checked queries exercise a nontrivial tensor split, an additive
choice under a redundant empty context, mismatched atoms, unused
resources, and the empty context. Load `linear-search-decision.elf`,
`linear-search-refutation.elf`, and `linear-search-complete.elf`
after the branch enumerator. The arithmetic and proof prerequisites
are `math/nat.elf`, `math/prime.elf`, `math/euclid.elf`,
`linear-cut.elf`, `linear-eliminate.elf`, `linear-analytic.elf`,
and `linear-search-bound.elf`.
