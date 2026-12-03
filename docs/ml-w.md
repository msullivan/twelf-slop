# Inference with independently instantiated closed schemes

The starting fragment uses the let-free expressions and
first-order types from [ML inference](ml-inference.md). A body
may use polymorphic variables supplied by an enclosing
environment of closed schemes. Lambda parameters inside a body
remain monomorphic. Each use of a scheme receives its own
fresh type slots.

After the monomorphic inference files, load
`pl/ml-w-body.elf`, `pl/ml-w-substitution.elf`,
`pl/ml-w-sound.elf`, `pl/ml-w-complete.elf`, and
`pl/ml-w-principal.elf`. The body generator is sound and
complete against declarative typing under the same schemes.
`mw-body-infer` runs the checked unification solver.
`mw-body-principal` states that every declarative body type
is an instance of the inferred type, and `mw-body-refutes`
refutes any purported declarative typing after rejection.

## Sequencing let inference

Next load `pl/ml-w-widen.elf`, `pl/ml-w-let.elf`,
`pl/ml-w-instances.elf` and `pl/ml-w-examples.elf`.
The program syntax includes a checked pure monomorphic
subprogram, a body with independently instantiated schemes,
and a polymorphic let. The inference algorithm first infers the
right-hand side under the preceding closed schemes, generalizes
its residual variables, and extends the scheme environment
before inferring the body. A right-hand side can refer to
earlier let bindings and can itself be a let program.

The declarative let rule can choose any type of its right-hand
side. `mw-program-principal` uses the checked fact that
widening an environment's schemes preserves typing. That
allows an alternative declaration to be transported to the
inferred, more general binding before applying the body
induction hypothesis. `mw-program-sound` returns typing
evidence on success, `mw-program-instance` proves that every
instance of the inferred type is a declarative type of the
same program, and `mw-program-refutes` excludes any typing
after rejection.

The examples check independent instantiation at self-application
of let-bound identity, a nested let, factorization through a
less general declarative binding, and rejection of Boolean
negation applied to a function. Another example infers
`let id = ... in let alias = id in alias alias true` with
`id` in scope in the second right-hand side.

The inference theorem covers let programs over closed schemes.
Lambdas, applications and conditionals occur in let-free bodies
and in let-free right-hand sides. General Algorithm W for lets
inside these expression forms, including captures of monomorphic
lambda parameters, is outside this theorem.

## Generalization under environment substitution

`pl/ml-w-generality.elf` uses the first-order instance
characterization in `pl/ml-generalization-correct.elf`.
It defines substitution on a scheme's free variables and
checks its interaction with instantiation in both directions.

`mw-generalization-widen` proves the generality direction
used when later unification refines a let's environment.
Given an environment Γ, type T, and substitution S, the
scheme obtained by applying S to the free variables of
`generalize(Γ, T)` admits every instance of
`generalize(S(Γ), S(T))` under the same ambient assignment.
It can admit additional instances because earlier quantified
variables are preserved. `pl/ml-w-generality-examples.elf`
checks this construction with one captured variable and one
quantifiable variable.

## Principal pairs for open environments

With `pl/ml-w-generality.elf` loaded before
`pl/ml-w-body.elf`, the body engine also handles open
schemes whose free metavariables belong to the symbolic
environment. Load `pl/ml-w-open.elf` after the body
generation and completeness files. It reserves distinct
coordinates for the existing metavariables and for new
inference slots, so a solver substitution can be restricted
to a substitution on the input environment.

`mw-open-infer` returns a declaratively typed pair
consisting of an environment substitution and a result type,
or a rejection trace. `mw-open-principal` proves that any
typing under any instance of the input environment factors
through this pair. The same factor applies to the inferred
result type and composes with the inferred substitution on
the environment. `mw-open-refutes` excludes a typing under
any instance of the input environment after rejection.
`pl/ml-w-open-examples.elf` checks constraining a captured
monomorphic function parameter, and separately constraining
only the free part of an open scheme.
