# Associative Lambek calculus with cut elimination

The formalization uses the associative Lambek calculus `L*` over atoms,
product `A · B`, right residual `A / B`, and left residual `B \\ A`.
A sequent has an ordered antecedent and exactly one succedent. Antecedents
can be empty. The empty context is a structural identity, and formulas
have no unit connective.

Contexts are trees. Reassociation and insertion or removal of empty
contexts preserve their ordered leaf sequences. The flattening theorem
also goes in the other direction: two trees that flatten to the same
sequence are related by the structural equations. A checked example
rules out exchanging two distinct atoms by those equations.

The product right rule concatenates its premises' antecedents in order.
The right residual introduction discharges an argument on the right,
and the left residual introduction discharges it on the left. A residual
left rule places its argument antecedent on that same side of the
principal formula. Left rules and cut use an explicit path to the
subtree they replace.

## Checked results

All totality declarations use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `lb-identity` | Any formula | A cut-free proof of its identity sequent using only atomic identity |
| `lb-replace-eq-place` | A context equation and a formula occurrence replacement | The replacement at the transported occurrence and an equation between the resulting contexts |
| `lb-replace-overlap` | A formula replacement and a block replacement in the same context | A commuting pair of disjoint replacements or evidence that the formula lies inside the block |
| `lb-cut` | Two cut-free proofs and the cut-formula location in the consumer | A cut-free proof of the substituted sequent |
| `lb-eliminate` | Any derivation with cut and general identity | A cut-free derivation of the same sequent |
| `lb-include` | A cut-free proof | A derivation in the full calculus |
| `lb-flatten-preserve`, `lb-flatten-complete` | Context equality or equal flattened sequences | The corresponding equality in the other representation |
| `lb-order-no-swap` | An equation exchanging two distinct atom occurrences | An inhabitant of the empty contradiction type |

Cut admissibility proceeds lexicographically on the cut formula, producer,
consumer, and the phase that dispatches the remaining case. A nonprincipal
cut moves through the producer or consumer. In a principal product cut,
the two factors are cut separately. In either principal residual cut,
the operand is supplied to the residual right premise and the resulting
numerator is cut into the residual left continuation. Each principal
reduction uses smaller formulas. The queries exercise all three principal
reductions, including empty-context residual introductions.

## Load order

Load [`nat.elf`](../math/nat.elf) and then these signatures.

1. [`lambek.elf`](../logic/lambek.elf)
2. [`lambek-identity.elf`](../logic/lambek-identity.elf)
3. [`lambek-context.elf`](../logic/lambek-context.elf)
4. [`lambek-cut.elf`](../logic/lambek-cut.elf)
5. [`lambek-eliminate.elf`](../logic/lambek-eliminate.elf)
6. [`lambek-order.elf`](../logic/lambek-order.elf)
