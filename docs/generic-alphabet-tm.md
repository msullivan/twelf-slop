# Single-tape machines over arbitrary finite alphabets

[generic-alphabet-tm.elf](../computability/generic-alphabet-tm.elf)
defines a two-way infinite single tape with an alphabet of size
`K + 1` indexed by `pr-index (nat/s K)`. The first symbol is blank.
Each explicit state has a vector of `K + 1` transitions. A missing
state halts. The two tape stacks list cells nearest to the head first
and a missing tape cell reads as blank.

Load this file after `turing.elf` and `partial-recursive.elf`.

[generic-alphabet-tm-determinism.elf](../computability/generic-alphabet-tm-determinism.elf)
checks `gat-halts-unique` with two runs from the same configuration
and their final configuration equality as output. Load it after the
machine definition.

[The codec](../computability/generic-alphabet-tm-codec.elf) uses a fixed
zero guard and one bit per source symbol, with a one at the symbol's
index. Its total tape encoding places the head on the guard and
reverses each block in the left stack. It allows native blank padding
beyond both ends of the coded tape. [The finite script assembler](../computability/generic-alphabet-tm-script.elf)
checks the native rows for a sequence of reads and writes at any
absolute state offset, and proves that native paths execute those
scripts. [The motion lemmas](../computability/generic-alphabet-tm-motion.elf)
verify the effect of writing blocks and walking left over encoded
blocks or unallocated blank cells.

Load the codec after the machine definition, the script assembler
after the codec, `turing-link.elf` and
`register-to-tm-sweeps.elf`, and the motion lemmas after the assembler.

[The allocation routine](../computability/generic-alphabet-tm-allocate.elf)
selects an existing block or writes a blank-symbol block into unused
space. [The boundary routines](../computability/generic-alphabet-tm-travel.elf)
verify each direction, including both explicit and implicit blanks.
[The move compiler](../computability/generic-alphabet-tm-move.elf)
assembles those routines and checks `gat-move-run`. Given a source
tape move and a coded source tape, it produces a native path to a
coded result tape. The path starts at the current block's first data
bit with its guard already restored.

Load these three files in that order after the motion lemmas.
