# Indexed Turing machines

`it-machine T S A` has `T` tapes, `S` states, and `A` tape symbols.
`it-sttm S A` abbreviates the one-tape instance. State numbers have
type `fin S` and symbols have type `fin A`. A machine designates one
symbol as blank, so an empty alphabet cannot describe a machine.

`it-table T S A S` is a vector of `S` transition rows. Each row has
one level per tape and a vector of `A` branches at each level. A
`fin S` selects the row and the vector of scanned symbols selects a
leaf. The leaf explicitly stops or gives a bounded next state and
a vector of `T` writes and motions. Each motion is left, right, or
stay. A tape holds the scanned symbol between two `fin-list A`
lists. Each list stores the cells on that side in nearest-first order.
Moving off the stored portion of a tape reads the designated blank.

`it-tick` computes a stop or next configuration for every closed
machine and bounded configuration. `it-tick-build` returns its
derivation, `it-tick-unique` equates any two outcomes, and
`it-halts-unique` equates the final configurations of any two
halting runs from the same start.

Load [natural numbers](../math/nat.elf) and [finite indices](../math/fin.elf),
then [the indexed machine](../computability/indexed-tm.elf),
[determinism](../computability/indexed-tm-determinism.elf), and
[transition witnesses](../computability/indexed-tm-tick-build.elf).

The [direct binary compiler](indexed-tm-binary.md) converts a ternary
one-tape machine to a binary one. The [lambda compiler](indexed-tm-lambda.md)
accepts any indexed one-tape machine. Both preserve and reflect halting
with a final-configuration encoding. The [multitape embedding](indexed-tm-multitape.md)
and [reverse bridge for ternary machines with zero as blank](indexed-tm-legacy-multitape.md)
connect the indexed semantics to existing multitape developments. Through
those bridges, Twelf also checks compilation of an indexed ternary
multitape machine with zero as blank to an indexed ternary one-tape
machine, with the complete source tape vector encoded at the end.

## Assembly and resolved machines

The legacy table names specialize a [shared assembly representation](../computability/tm-assembly.elf)
by tape count, alphabet, and supported motions. Assembly fragments use
numeric labels so relocation and concatenation can describe targets before
the final state bound is known. The old tape, state-observation, lookup, and
execution names preserve the spelling used in existing proofs. Their stop
instructions and the resolved `it-action/stop` use the same constructor.
The [shared assembler](tm-assembler.md) resolves labels to finite states
and preserves ticks, halting, and exact recorded tape cells.

The indexed [bounded linker](indexed-tm-link.md) handles already resolved
components. Its state embeddings preserve each component's execution and
clock. The one-tape handoff replaces a certified left stop row with a stay
transition to the right entry, preserving the exact intermediate tape.
