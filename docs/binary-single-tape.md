# Single-tape machines with a two-symbol alphabet

The deterministic machine in
[the binary tape model](../computability/binary-single-tape.elf)
has a two-way infinite tape over ({0,1}). The symbol (0) doubles
as the blank. The length-indexed transition table has two actions per state,
and its only directions are left and right.

`b2-symbol`, `b2-stack`, and `b2-tape` are abbreviations for the
two-symbol instances of the indexed machine data. The binary pop and
both binary shifts use the indexed operations with zero as blank.
[Indexed data and semantics](indexed-tm.md)

The list and sized vector views share natural-number addresses and the
same interpreter. An address past the table stops in place.
`asm-reindex-build` equips the existing table with its length index
while keeping its tapes and control addresses.
[Shared semantics](../computability/indexed-tm.elf) ·
[Indexed table model](indexed-tm.md)

The ternary compiler uses two-cell blocks. The source symbols blank, zero,
and one use the codes (00,01,10), respectively. At each source entry
the physical head is on the first bit of the current block. The physical
left stack represents each block in reverse order. Entirely unvisited
regions already consist of zeroes, so implicit binary cells represent
implicit ternary blanks. See
[the tape encoding](../computability/binary-single-tape-codec.elf).

Each source table row compiles into ten binary states. A source move
reads both bits, writes the second then the first bit, and advances or
retreats to the next block. It takes exactly four binary moves. An explicit
source stop takes two moves to read and return to the block boundary,
followed by the stopping tick. A missing source row stops at the block
boundary in one tick. Both cases preserve the encoded result tape.
See [the compiler](../computability/binary-single-tape-compile.elf) and
[the local step proof](../computability/binary-single-tape-step.elf).

The checked whole-machine theorems apply to all block-aligned encodings
of a ternary entry, with arbitrary finite zero padding at either end.
`b2-halt-forward` converts a source halt to a binary halt, and
`b2-halt-reflect-cost` reflects any binary halt from such an entry.
Both expose the final aligned tape and an exact clock. For (s) counted
source ticks, the binary cost is (4(s-1)+h), where (h=1) for a missing
row and (h=3) for an explicit stop. Thus (4s) bounds the binary ticks.
See [forward correctness](../computability/binary-single-tape-correct.elf)
and [reflection](../computability/binary-single-tape-reflect.elf).

For a source table with (n) rows, the binary compiler emits exactly
(10n) rows. Source state (q) has entry address (10q), and every
offset (0) through (9) in a present row's block is allocated. Conversely,
a physical address below (10n) decodes to a present source state and
an offset below ten. For (qge n), the entry address is outside the
binary table and both symbols stop there. This covers source programs that
deliberately jump to a missing row. See
[the checked length multiplication and address proofs](../computability/binary-single-tape-size.elf).

The nondeterministic binary model pairs two sized tables with shared
natural-number state labels. Each selected branch uses its own length to
determine a missing row. The checked cross-branch run jumps out of a
one-row branch and continues at that label in a two-row branch.
[Binary branch selection](../computability/binary-alphabet-nondeterministic.elf)

## Compiling sources that allow stays

`se-b2-build` composes stay elimination with the same ternary-to-binary
compiler. The first stage uses four rows per ternary row and the
binary stage multiplies that count by ten. `se-b2-input-build` constructs
the composed entry encoding. `se-b2-preserve` and `se-b2-reflect` transfer
halting in both directions and give the final tape via the two
encodings. The intermediate ternary tape can include extra explicit
trailing zeroes. Load the composition after stay elimination and
binary halting reflection.
[Stay elimination](indexed-tm-stay-elimination.md) ·
[Composition](../computability/binary-single-tape-stays.elf)

## Linking binary phases

The binary linker appends a right table and relocates its jump targets by
the length of the left table. It preserves the tapes and exact clocks of
the relocated right-hand runs, including their implicit stops at missing
rows. It also preserves every moving prefix whose starting states stay
within the left segment. See
[table relocation and linking](../computability/binary-single-tape-link.elf).

The sequential linker replaces a selected two-stop row of the first
machine with a one-cell move right and inserts one restore row before
the relocated second machine. The restore row moves left to the second
entry. The two-move handoff leaves the tape unchanged when the right
neighbor is explicit. If the neighbor was implicit, the handoff makes
one zero explicit. The linked time is the sum of the standalone halting
times plus one tick, since the two handoff moves replace the first stopping
tick. The halt slot at (10q+9) of any present compiled ternary state
can serve as the selected row. See
[sequential linking and the checked example](../computability/binary-single-tape-sequence.elf).

Reflection for sequential linking assumes that the initial state is in
the left table and that the original left moves target only allocated
left rows. Under those hypotheses, a linked halt either stops in an
unchanged left row, or it crosses the selected stop row and halts in the
relocated right phase. An observed final state in the right segment
forces the second case. The proof recovers both original halts, the
handoff tape, and the exact clock equation. An unrestricted left
program can jump to what was a missing row and accidentally reach
appended code, so the left target bound is necessary. See
[relocation reflection](../computability/binary-single-tape-link-reflect.elf)
and [sequential reflection and examples](../computability/binary-single-tape-sequence-reflect.elf).
