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
