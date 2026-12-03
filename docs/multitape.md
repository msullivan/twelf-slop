# Finite-arity Turing machines and marked words

[The multitape model](../computability/multitape.elf) indexes tape
vectors and actions by the number of tapes, including zero. Each
state row is a complete ternary decision tree with one level per
scanned symbol. Its leaves stop or write and move each head. A head
can move left, move right, or stay. A missing row stops.

[The marked-word encoding](../computability/multitape-marked.elf)
places the tapes in successive segments of one finite word. Each
segment contains every explicitly represented cell in left-to-right
order, marks its scanned cell, and ends with a separator. It
distinguishes an explicitly stored blank from the implicit blank
beyond a tape's stored cells. Twelf checks total encoding and
preservation of the complete scanned-symbol vector.

[The word edit rules](../computability/multitape-marked-edit.elf)
write and move a marker inside a segment or insert a marked blank
when a move crosses a segment boundary. The rules operate on
adjacent cells and separators. Twelf checks that these edits
produce the encoding of the physical tape vector after any
multitape action. [Determinism](../computability/multitape-marked-unique.elf)
ensures the same segments and edits are selected in the reverse
direction.

[The simulator](../computability/multitape-marked-run.elf) scans the
word, selects a source table entry, and applies a word edit.
`mw-tick-forward` and `mw-tick-reflect` relate each source tick to
one word macro step. `mw-halts-forward` and `mw-halts-reflect`
give both directions of halting correspondence, with equal state
numbers and the complete final tape vector encoded. The example
runs a two-tape table that moves its heads in opposite directions,
including a move into an implicit blank.

Load `nat.elf`, `turing.elf`, `multitape.elf`,
`multitape-marked.elf`, `multitape-marked-edit.elf`,
`multitape-marked-unique.elf`, and `multitape-marked-run.elf` in
that order. The word simulator's scan and edit are macro steps.
Realizing them as individual steps of a finite single-tape
transition table requires a further compilation proof.

[A finite single-tape reader](../computability/multitape-marked-native-scan.elf)
realizes a scan of one segment over an indexed alphabet. It starts
on the first cell, reads the marked symbol, and exits immediately
after the separator. The selected exit identifies the symbol.
`mg-segment-run` constructs the halting execution and identifies
both the untouched remainder and the cells passed by the head.
`mg-segment-reflect` identifies the exact endpoint of every
terminating run on that encoded segment. The checked query reads
a marked one after a plain blank.

[An insertion macro](../computability/multitape-marked-native-insert.elf)
opens a cell anywhere before an encoded suffix. It carries each
overwritten symbol to the right, writes the last symbol against the
exterior blank, then rewinds to a temporary anchor. It restores
the anchor and exits at the inserted cell with the suffix intact.
`mg-insert-run` checks halting and `mg-insert-reflect` identifies the
exact endpoint. The query inserts a marked blank before a separator.

Load `partial-recursive.elf`, `generic-alphabet-tm.elf`, and
`generic-alphabet-tm-determinism.elf` before
`multitape-marked-native-scan.elf`, and load the insertion macro
after the reader. The complete word simulator still needs
finite-table dispatch and composition of the segment macros.

[The native segment edit compiler](../computability/multitape-marked-native-edit.elf)
selects a finite table for each write and head motion. The tables
carry out stay, left, and right within a segment. At either edge
they use insertion to introduce a marked blank. `mg-edit-run`
realizes each word edit with an unchanged following tail and
stops just after the segment separator. Its endpoint records the
entire updated segment in the left tape stack. `mg-edit-reflect`
checks that endpoint for every halting execution on the same input.
The right-edge query writes zero and moves into an implicit blank.

Load `multitape-marked-native-edit-code.elf` and
`multitape-marked-native-edit.elf` after the insertion macro.
