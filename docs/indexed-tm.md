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
