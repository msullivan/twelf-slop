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

## Rank-one schemes and let generalization

`pl/ml-generalization.elf` defines rank-one schemes with
separate coordinates for ambient and quantified variables.
`mg-generalize-build` computes the scheme for a monotype in
an environment. It quantifies exactly the type variables
absent from the environment, allowing unused quantified
positions in the concrete encoding. The instantiation
operation assigns ambient variables and quantified variables
independently.

`pl/ml-generalization-correct.elf` relates this operation
to ordinary substitutions. `mg-generalized-instance` shows
that every scheme instance comes from a substitution on the
original type whose action on the environment agrees with the
ambient assignment. `mg-instance-agreement` proves the converse.
`pl/ml-generalization-closed.elf` applies these results to
principal types inferred for closed monomorphic terms. A
generalized principal scheme has exactly the declarative
types of its original expression as instances.

`pl/ml-let.elf` defines declarative rank-one typing. Lambda
parameters have monomorphic types. Let-bound variables are
generalized relative to the environment and can instantiate
their schemes separately at each use. In `pl/ml-let-support.elf`,
the support theorems prove that a scheme environment's
projection contains exactly its free metavariable occurrences.
`pl/ml-let-examples.elf` checks a generalization with one
ambient and one quantified variable, and a let where identity
is used both at Bool and at a function type.

Load these files in the order above after the monomorphic
inference files. Executable principal inference covers the
monomorphic fragment. Inference for arbitrary terms containing
polymorphic let is a further theorem.
