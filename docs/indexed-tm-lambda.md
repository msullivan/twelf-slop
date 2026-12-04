# Indexed single-tape machines in lambda calculus

The direct compiler accepts any `it-sttm H S A`, the one-tape instance of
the indexed machine model with `S` transition rows, a nonempty
alphabet of size `A`, and stay allowance `H`.
The compiler encodes natural-number state labels and finite symbol
indices as Scott numerals. The table selector reads the row at the
current state, then the action at the scanned symbol. A state label
past the table selects stop and is retained in the final encoding.
Symbol zero is blank. The tape stores its two stacks as Scott lists,
with the nearest neighbor first. Popping an empty stack supplies the
encoded blank. A stationary write replaces the scanned symbol and
preserves both stacks.

All judgments below are total in closed worlds.

| Judgment | Inputs | Result |
| --- | --- | --- |
| `itl-compile` | Indexed single-tape machine | A pure call-by-value lambda program |
| `itl-input` | Indexed single-tape configuration | A lambda encoding of the state, scanned symbol, and both stacks |
| `itl-lookup-eval` | Compiled table, lookup derivation, and state and symbol encodings | An encoded action and a lambda evaluation selecting it |
| `itl-preserve` | Compiler derivation, initial configuration encoding, and a native halting run | A lambda evaluation returning the exact encoding of the final native configuration |
| `itl-reflect` | Compiler derivation, initial configuration encoding, and a terminating lambda evaluation | A native halting run and an encoding identifying its full final configuration with the target result |

The compilation and halting proof reuse the existing lambda calculus
and its administrative beta lemmas. The proof for a single tick
selects one of the stop, left, right, and stationary branches. The
reflection proof uses the size of the target evaluation derivation
and reconstructs the source tick through the checked indexed tick
builder.

Load `computability/indexed-tm-lambda.elf` after `math/fin.elf`,
`computability/indexed-tm.elf`, and the lambda encoding and
administrative lemmas in `computability/lambda-scott-encoding.elf`.
Load `computability/indexed-tm-lambda-run.elf` after that compiler
and `computability/indexed-tm-tick-build.elf`. The run signature
includes a query for both proof directions on a machine with two rows
and four symbols. It moves left off the
stored tape, writes in place, and jumps past the table. The exact final
state label and tape are recovered.

The [partial-recursive composition](tm-lambda-direct.md) reuses this
evaluator and its checked de Bruijn denotation.
