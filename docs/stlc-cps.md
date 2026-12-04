# Call-by-value CPS for STLC

The source is the simply typed call-by-value lambda calculus
with Booleans in `pl/stlc.elf`. The target uses separate syntax
for the same expression forms. Separating the LF syntax sorts
ensures that a target expression cannot mention a source
variable. Both languages model binding with higher-order
abstract syntax.

`pl/stlc-cps.elf` relates source types to translated value
types. Booleans translate to Booleans. A source function from
`A` to `B` takes a translated argument at `A'` and then a
continuation from `B'` to Bool. Bool is the fixed answer type.
The application translation evaluates the function before the
argument. The conditional translation evaluates the guard and
passes the same continuation to both branches.

`sc-build` constructs a translation from any source typing
derivation and a target continuation. Its binding context
connects a source variable to its target variable. Load
`pl/stlc-cps-typing.elf` after the translation. It proves
uniqueness of translated types and proves typing for every
value and computation translation. `sc-translate-typed` combines
existence and type preservation for closed source expressions
and typed continuations. The result has target type Bool.

## Operational simulation

Load `pl/stlc-cps-evaluation.elf` next. It defines the target's
call-by-value steps and connects the existing source
small-step semantics in `pl/stlc-safety.elf` to a big-step
evaluation for every finite source run that ends at a value.

`sc-simulate-steps` in `pl/stlc-cps-simulation.elf` takes such
a closed source run, a CPS translation of the initial source
expression, and a target continuation that is a value. It
constructs a target reduction sequence to the continuation
applied to a translation of the source result. The application
case substitutes the related source and target arguments
into the translation under the lambda. The simulation proves
forward correspondence for terminating runs.

`sc-run-bool` uses the identity continuation for a closed
Boolean expression. It produces a typed target computation,
a finite run to the same Boolean, and a typing for that value.
`pl/stlc-cps-examples.elf` checks a source application that
negates true and verifies that its translated computation
reduces to false. Load the example after the simulation.
