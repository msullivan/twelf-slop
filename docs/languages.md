# Programming language formalizations

## Simply typed lambda calculus with Booleans

[`pl/stlc.elf`](../pl/stlc.elf) defines arrow and Boolean types, lambda
abstraction and application, Boolean literals, and conditionals. Evaluation
is small-step, left-to-right call-by-value. It evaluates a conditional's guard
before selecting a branch. Higher-order abstract syntax uses LF binding for
lambda abstraction and LF application for substitution.

[`pl/stlc-safety.elf`](../pl/stlc-safety.elf) proves the following results
by Twelf totality checking in the empty LF world.

- `stlc-preservation` takes a typing derivation and an evaluation step and
  produces a typing derivation of the same type for the reduct. In the beta
  case, applying the typing premise for the lambda body to the argument
  and its typing derivation performs substitution.
- `stlc-progress` takes a closed typing derivation and produces evidence
  that the expression is a value or can take a step. Its application and
  conditional cases use canonical forms to refine well-typed values.
- `stlc-steps-preservation` extends preservation to any finite sequence of
  steps, including zero steps. `stlc-safety` combines it with progress at
  the endpoint, so a closed well-typed expression cannot reach a stuck
  expression in finitely many steps.

[`pl/stlc-determinism.elf`](../pl/stlc-determinism.elf) proves
`stlc-value-cannot-step` by coverage of the incompatible constructors.
Its output family has no inhabitants. `stlc-step-deterministic` produces
equality of the two targets of any pair of steps from the same closed
expression. It does not require a typing derivation.

Load these files in the order shown above.

## Explicitly typed System F

[`pl/system-f.elf`](../pl/system-f.elf) defines arrow types and universal
types, explicitly type-annotated lambda abstraction, term application,
type abstraction, and explicit type application. LF functions represent
both types and terms under their respective binders. Call-by-value evaluation
does not reduce under either kind of abstraction.

[`pl/system-f-safety.elf`](../pl/system-f-safety.elf) proves
`sf-preservation` and `sf-progress` by totality in the empty LF world.
Preservation uses LF application for term substitution and for type
instantiation. Progress distinguishes the two kinds of values through
the type of the application operator.

[`pl/system-f-unique.elf`](../pl/system-f-unique.elf) proves
`sf-type-unique` by totality in a world with free type variables and
term variables paired with a single typing assumption each. Two typing
derivations for the same expression therefore produce equal types.
Load the syntax and semantics file before both proof files.
