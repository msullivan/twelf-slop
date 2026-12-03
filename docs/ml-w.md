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
and a polymorphic let. The inference algorithm first infers a
closed right-hand side, generalizes its residual variables,
and extends the scheme environment before inferring the body.
A closed right-hand side can itself be a let program.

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
negation applied to a function. This theorem covers the
closed-right-hand-side fragment. General Algorithm W for
let-bound expressions that capture enclosing lambda parameters
is outside this theorem.
