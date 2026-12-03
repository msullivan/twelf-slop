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
