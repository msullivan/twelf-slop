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
