# Finite-arity to single-tape Turing machine compilation

`mf-compile-build` flattens an indexed multitape machine over any
nonempty alphabet to a stay-free, finite-alphabet single-tape table.
`mp-finite-compile-build` follows it with alphabet encoding to
produce a ternary table. `mp-ternary-compile-build` provides that
composition for ternary source machines and supplies the marked
encoding used by existing readout proofs. The source and target
tables retain their exact row counts.
[Compiler and correctness](../computability/multitape-finite-alphabet.elf) ·
[Ternary specialization](../computability/multitape-to-turing-build.elf)

The reverse embedding handles every positive tape arity and leaves
the inactive tapes exactly unchanged. [Reverse embedding](multitape-one.md)

## Model and marked-word correspondence

The indexed model indexes tape vectors and actions by the number
of tapes, including zero. Each
state row is a decision tree with one level per tape and one branch
per symbol at each level. Its leaves stop or write and move each
head. A head moves left or right and can stay when the motion policy
allows it. A missing row stops. [Indexed model](../computability/indexed-tm.elf)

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
The native compiler below realizes them with finite transition tables.

## Single-tape assembly and run correspondence

`mf-plan-build` plans a reader for each decision node already present
in the source table. A reader moves through one marked segment and
branches on the head symbol at its separator. After selecting an
action the simulator rewinds, updates the marked segments, and
returns to the root at the next mapped state. An edit that crosses
an explicit boundary inserts a marked blank. The insertion macro
shifts the remaining suffix up to the exterior blank and restores
the insertion point.
[Planner](../computability/multitape-finite-plan.elf) ·
[Reader](../computability/multitape-marked-reader.elf) ·
[Editor](../computability/multitape-marked-generic-edit.elf) ·
[Insertion](../computability/multitape-marked-insert.elf)

`mf-assemble-build` places each planned unit at its native table
address and resolves its jumps. `mf-tick-forward` relates a source
move to a nonempty path on that table and a source stop to a native
halt. `mf-halts-forward` and `mf-halts-reflect` lift the relation to
complete executions and recover the structure of every final source
tape. Reflection reconstructs the source halt state, which is distinct
from the compiler's internal halt address.
[Assembly](../computability/multitape-finite-assembly.elf) ·
[Tick simulation](../computability/multitape-finite-tick.elf) ·
[Halting correspondence](../computability/multitape-finite-alphabet.elf)

The marked alphabet contains `2A + 7` symbols for source alphabet
size `A`. Its two source-sized blocks code ordinary and head-marked
cells. The ternary specialization has 13 symbols and uses the
literal layout expected by the existing launch and readout proofs.
`sources.cfg` loads the encoding and local macros before the counted
sweeps and halting proof.
[Marked alphabet](../computability/multitape-marked-alphabet.elf) ·
[Counted execution](complexity.md) · [Checked signature order](../sources.cfg)
