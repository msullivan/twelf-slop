# Concrete runtime components for the SAT compiler

## Native output readout

`ro-table` is a concrete seven-tape ternary table. It consumes an
interleaved binary stack encoding on tape one, preserves tapes two
through six, and writes an ordinary binary word onto tape seven. The
input stack's logical contents end in an explicit blank payload.
Tape seven starts with a blank left sentinel and a blank-only right
stack. Its scanned symbol can initially be any ternary symbol.

`ro-copy-rewind` constructs the copying and rewind path in exactly
`3*n+2` moves, for a word of `n` binary bits. It finishes one cell
before the output. `ro-copy-halt` moves to the first cell and stops,
giving `3*n+3` moving ticks and one final stop. The output has an
explicit terminal blank with optional trailing blank padding. The
readout retains the single blank anchor immediately to its left.

Load [the readout controller](../computability/cook-levin-readout-table.elf)
and [its timed correctness proof](../computability/cook-levin-readout.elf)
after `register-mt-cost.elf` and `logic/sat-tableau-bit-bound.elf`.
## Linked generator and decoder

The readout remains executable when other rows follow its explicit stop.
[The linker](../computability/cook-levin-readout-link.elf) places the
decoder at addresses zero through three and shifts generator states
accordingly. It changes an explicit generator stop to one decoder
entry tick. At that entry it blanks all seven scanned cells while
preserving every head position and both side stacks.

[The composition proof](../computability/cook-levin-readout-compose.elf)
checks the complete linked runtime from a certified structured generator.
A generator that finishes with a packed binary output stack on its
first bank and an empty seventh bank yields a conventional binary output
word on the seventh tape. The moving-tick count is the weighted
structured cost plus the compiler root jump, one decoder entry tick
and the decoder's 3*n+3 moves. The final stop costs one tick. These
theorems use the encoded initial stack machine configuration.

Load the linker and composition signatures in order after the readout
and register structured cost files. These are concrete runtime
components conditional on the structured generator's evaluation and
output correctness.
