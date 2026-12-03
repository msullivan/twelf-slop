# ML type inference

The monomorphic fragment has variables, lambdas, application,
Booleans and conditionals. A term's de Bruijn variable context
is independent of the finite type-metavariable context used by
[unification](unification.md).

`pl/ml-inference.elf` defines declarative typing and constraint
generation. A preliminary traversal allocates one type slot per
lambda parameter and application result. The generator consumes
these slots in a fixed order. In the closed entry point
`mi-problem-build`, the initial supply is the identity
substitution over the slot budget, so every consumed slot is a
different metavariable. No type annotations are required.

Load `pl/ml-inference-sound.elf` and
`pl/ml-inference-complete.elf` next. `mi-problem-sound`
turns any solution of the generated problem into a declarative
typing at the substituted result type. `mi-problem-complete`
turns any declarative typing over any finite type context into
such a solution. The completeness proof fills the fresh slots
with the parameter and application result types from the given
declarative derivation. The internal theorems also account
for substituting into a nonempty variable environment.

`pl/ml-inference-principal.elf` runs the unification solver
on the generated constraints. `mi-infer` produces either a
declaratively typed result or a rejection trace for every
closed expression. `mi-principal` proves that every
alternative declarative type is an instance of the inferred
type, and `mi-instance-typing` proves that every instance is
a declarative type. `mi-rejected-refutes` shows that any
purported typing of a rejected expression gives a contradiction.

Load `pl/ml-inference-examples.elf` last. Its queries check the
principal type of the identity function, its specialization
to Bool, application to true, and rejection of self-application.
