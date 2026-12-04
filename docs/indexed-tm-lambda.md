# Indexed single-tape machines in lambda calculus

The direct compiler accepts any `it-sttm S A`, the one-tape instance of
the indexed machine model. The machine specifies the blank among its
`A` symbols. The compiler encodes both finite states and finite symbols
as Scott numerals, and each transition row as a selector over the
encoded symbols. The table selector first selects the state row and
then the action. The tape stores its two stacks as Scott lists, with the
nearest neighbor first. Popping an empty stack supplies the machine's
encoded blank. A stationary write replaces the scanned symbol and
preserves both stacks.

All judgments below are total in closed worlds.

| Judgment | Inputs | Result |
| --- | --- | --- |
| `itl-compile` | Indexed single-tape machine | A pure call-by-value lambda program |
| `itl-input` | Indexed single-tape configuration | A lambda encoding of the state, scanned symbol, and both stacks |
| `itl-lookup-eval` | Compiled table, state and symbol lookup derivations, and their encodings | An encoded action and a lambda evaluation selecting it |
| `itl-preserve` | Compiler derivation, initial configuration encoding, and a native halting run | A lambda evaluation returning the exact encoding of the final native configuration |
| `itl-reflect` | Compiler derivation, initial configuration encoding, and a terminating lambda evaluation | A native halting run and an encoding identifying its full final configuration with the target result |

The compilation and halting proof reuse the existing lambda calculus
and its administrative beta lemmas. The proof for a single tick
selects one of the stop, left, right, and stationary branches. The
reflection proof uses the size of the target evaluation derivation
and reconstructs the source tick through the checked indexed tick
builder.

Load `computability/indexed-tm-lambda.elf` after `math/fin.elf`,
`computability/indexed-tm.elf`, and the administrative lemmas in
`computability/tm-lambda-direct-tick.elf` with its prerequisites.
Load `computability/indexed-tm-lambda-run.elf` after that compiler
and `computability/indexed-tm-tick-build.elf`. The run signature
includes a query for both proof directions on a two-state machine
with four symbols and a nonzero blank ordinal. It moves left off
the stored tape, writes in place, and halts with the exact expected
final tape.
