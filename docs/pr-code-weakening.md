# Numeric weakening of the input arity

`pr-code-weak` is a primitive-recursive compiler of numeric
program codes. Its inputs are the source arity and source code.
The compiler generates the consecutive projections for the
original arguments and wraps the source program in their
composition. The resulting numeral is valid at every ambient
arity at least as large as the original arity.
[Numeric compiler](../computability/pr-code-weak-numeric.elf)

A checked argument split identifies the prefix of the input
at the source arity. Every source evaluation on that prefix
lifts to a weakened evaluation with any extra arguments.
Every actual weakened evaluation yields a source evaluation
on the same prefix and with the same numeric output.
[Projection semantics](../computability/pr-code-weak-projections.elf)

The output arity range is exact. If the raw source is valid at
the requested arity \(N\), its weakened code is valid at all and
only ambient arities at least \(N\). If the raw source is invalid
there, the result has no admissible arity.
[Validity reflection](../computability/pr-code-weak-validity.elf),
[Exact arity classification](../computability/pr-code-weak-arity.elf)

The guarded universal evaluator has the same correspondence
on raw inputs. Any returning run of a weakened code recovers
a valid source, the complete packed argument list, its split
at the specified source arity, and the source evaluation on
the prefix.
[Raw universal execution](../computability/pr-code-weak-universal.elf)

Weakening commutes with first-argument specialization at
the level of evaluation. Fixing the first argument and
then weakening gives the same source behavior as weakening
with that first argument retained and then fixing it.
[Specialization commutation](../computability/pr-code-weak-specialize.elf)
