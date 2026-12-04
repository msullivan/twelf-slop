# Call-by-value STLC with mutable references

The language has unit, Booleans, functions and references.
Variables are de Bruijn indices. Runtime locations use absolute
indices into the explicit store, with index zero at the
oldest cell. Allocation appends a cell and returns its index.
Dereferencing reads a cell. Assignment replaces the cell's
contents and returns unit. Evaluation reduces function
positions before arguments, guards before branches, and
assignment targets before the assigned expressions.

The typing judgment uses separate lists for store locations and
variables. The store judgment types each cell against the
whole store typing and requires its contents to be a value.
Store typing extension preserves the existing prefix. The
weakening theorem therefore leaves a runtime location and its
type intact when new cells appear. Store cells may hold
functions and other references.

The syntax in `pl/stlc-ref.elf` uses the natural numbers in
`math/nat.elf`. Load `pl/stlc-ref-substitution.elf` next for
capture-avoiding substitution, and
`pl/stlc-ref-substitution-typing.elf` for its typing theorem.
Both the renaming and substitution builders are total on
expressions. Their typing theorems account for lifting under
lambda binders and leave runtime locations untouched.
Load `pl/stlc-ref-store.elf` and `pl/stlc-ref-evaluation.elf`
after the syntax and substitution files.

## Checked metatheory

Load `pl/stlc-ref-store-typing.elf` after the store and
evaluation definitions. It proves that store typing extension
preserves location lookup and expression types, that a read
returns a correctly typed value, that a write of a correctly
typed value preserves store typing, and that allocation
appends the same index to the store and its typing.

- `sr-preservation` in `pl/stlc-ref-preservation.elf` takes a
  closed expression's typing, a well-typed store, and one
  evaluation step. It produces an extension of the initial
  store typing, a typing for the new store, and a typing at
  the same type for the new expression.
- `sr-steps-preservation` in the same file composes the store
  extensions along an arbitrary finite execution.
- `sr-progress` in `pl/stlc-ref-progress.elf` takes a closed,
  well-typed expression in a well-typed store. It produces
  evidence that the expression is a value or that the
  configuration can step.
- `sr-safety` in the same file combines finite preservation
  and progress. These theorems apply in the empty LF world.
  Closure of the evaluated expression is encoded by an empty
  object-language variable context.

Load `pl/stlc-ref-examples.elf` last. Its query checks a program
that allocates a Boolean reference, changes it from true to
false, and reads it through a reference captured under a lambda.
The final store has one Boolean cell containing false, and the
program returns false.
