# Concrete runtime components for the SAT compiler

## Native output readout

`ro-table` is a concrete four-tape ternary table. It consumes an
interleaved binary stack encoding on tape one, preserves tapes two
and three, and writes an ordinary binary word onto tape four. The
input stack's logical contents end in an explicit blank payload.
Tape four starts with a blank left sentinel and an empty right
stack. Its scanned symbol can initially be any ternary symbol.

`ro-copy-rewind` constructs the copying and rewind path in exactly
`3*n+2` moves, for a word of `n` binary bits. It finishes one cell
before the output. `ro-copy-halt` moves to the first cell and stops,
giving `3*n+3` moving ticks and one final stop. The output has an
explicit terminal blank and no extra trailing cells. The verifier
input convention uses an empty output left stack, while this
readout retains the single blank anchor immediately to its left.

Load [the readout controller](../computability/cook-levin-readout-table.elf)
and [its timed correctness proof](../computability/cook-levin-readout.elf)
after `register-mt-cost.elf` and `logic/sat-tableau-bit-bound.elf`.
This proof covers the output phase from an already generated binary
stack. The transition formula generator and the linker that joins
output readout to the compiled generator are independent obligations.
