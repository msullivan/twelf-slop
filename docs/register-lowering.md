# Lowering structured registers to three stacks

The compiler represents a register by as many `one` symbols as its
value, followed by a blank. An active bank packs these registers in
tuple order on the first stack. The second stack saves registers and
banks across subprograms. The third stack holds intermediate copies.
The representation relates each bank to a word prefix, so the
correctness statements permit arbitrary tails on all three stacks.

[The stack instruction set](../computability/register-lower.elf)
has a no-op, simultaneous edits to the three stack tops, sequencing,
and a loop that continues while a specified top symbol is `one`.
An edit is an insertion, a removal of a specified symbol, or an
unchanged stack. Twelf checks determinism of terminating executions.
[The symbol macros](../computability/register-lower-macros.elf)
implement register movement one symbol at a time.
[The bank macros](../computability/register-lower-banks.elf)
use those moves to copy an indexed register, save and restore entire
banks in reverse order, and remove a statically known number of
registers.

[The compiler](../computability/register-lower-compile.elf) lowers every
structured register instruction. A local frame saves its original bank,
executes its body, and returns the scalar result above the restored
bank. A counted loop maintains the remaining count and current index on
the save stack. An unbounded loop computes each test in a local frame,
branches on the first symbol of its result, and discards the result
before continuing or returning.

- [`rl-forward`](../computability/register-lower-forward.elf) takes a
  compiler derivation, a terminating register run, an input bank
  encoding, and the two other stack tails. It constructs a stack run
  and an encoding of the final bank. The run preserves all three tails.
- [`rl-reflect`](../computability/register-lower-reflection.elf) takes a
  compiler derivation, an input bank encoding, and any terminating run
  from that store. It constructs a register run and a bank encoding of
  its result and verifies that the complete final store is the
  corresponding encoding with its original tails.
- [`rl-pr-compile`, `rl-pr-forward`, and `rl-pr-reflect`](../computability/register-lower-pr.elf)
  compose the stack compiler with the partial-recursive compiler.
  The resulting code terminates exactly when the partial-recursive
  function evaluates and encodes the same scalar result. The checked
  example minimizes a test that is positive at zero and zero at one.

Load `nat.elf`, `turing.elf`, `partial-recursive.elf`, and
`pr-register.elf` with the register compiler's preservation and
reflection. Then load `register-lower.elf`, `register-lower-macros.elf`,
`register-lower-banks.elf`, `register-lower-compile.elf`,
`register-lower-forward.elf`, `register-lower-reflection.elf`, and
`register-lower-pr.elf` in that order.

## Finite transition tables

[Table compilation](../computability/register-lower-table.elf) places
each command at one address in a finite tree of instruction rows.
Each row contains only stack edits, a jump, a top-symbol branch, or a
stop. Its jump targets are absolute addresses. An address describes a
path in the tree, and an absent row stops the machine. The compiled
machine enters at the root and stops at the absent right child of the
root. A pop that expects the wrong symbol has no successor and cannot
serve as a halting step.

[`rl-machine-forward` and `rl-machine-reflect`](../computability/register-lower-table-proof.elf)
give both directions between a stack program's execution and a finite
table run. Reflection reconstructs an execution by consuming a strict
prefix of the halting path at each command. A loop's backedge can
return to the same row because the remaining run is smaller.

[`rl-pr-machine`, `rl-pr-machine-forward`, and `rl-pr-machine-reflect`](../computability/register-lower-table-pr.elf)
compose those results with partial-recursive evaluation. The
checked table examples execute successor at zero and a loop that
removes a one from the first stack. Load
`register-lower-table.elf`, `register-lower-table-proof.elf`, and
`register-lower-table-pr.elf` in that order after the stack compiler.
The existing single-tape `tm-table` model requires a further tape
encoding and simulation.

## Physical three-tape machines

[The tape encoding](../computability/register-lower-tapes.elf)
puts each stack on its own ordinary two-way tape. The head scans a
marker. Marker one means the cell to its left holds a stack symbol.
Marker zero identifies the bottom and has a blank to its left. The
right side holds blank cells, including any amount of explicit
padding. Push and pop write or clear two cells. A top test moves
left to inspect the payload and returns right to the marker.

[The physical table compiler](../computability/register-lower-tape-table.elf)
expands each stack row into up to three instructions. Instructions
see the three scanned symbols and write and move each head
independently. A compile-time phase records which instruction in a
row's block is active. The input and output of each block use the
entry phase and encode the complete stack store.

[`rtm-forward` and `rtm-reflect`](../computability/register-lower-tape-proof.elf)
relate halting runs of a stack table and its physical machine in
both directions. The proofs use the row correspondence from
[tape lookup](../computability/register-lower-tape-lookup.elf) and the
individual row simulations from
[tape steps](../computability/register-lower-tape-steps.elf).
The tape reflection theorem accounts for the exact halt address,
phase, and final tape contents.

[`rtm-pr-machine`, `rtm-pr-forward`, and `rtm-pr-reflect`](../computability/register-lower-tape-pr.elf)
compile all partial-recursive functions to finite three-tape
machines and check agreement on termination and output. The
successor query exercises both directions.

Load `turing-determinism.elf` alongside `turing.elf`. After the
finite stack table files, load `register-lower-tapes.elf`,
`register-lower-tape-table.elf`, `register-lower-tape-lookup.elf`,
`register-lower-tape-steps.elf`, `register-lower-tape-proof.elf`, and
`register-lower-tape-pr.elf` in that order.

## Interleaved layout on one tape

[The interleaved encoding](../computability/register-lower-single-layout.elf)
stores three top-first stack columns on one ordinary tape. Every row
has a guard and three marker-payload pairs. A marker distinguishes a
stored blank from an absent element. The starting guard is zero and
the following row guards are blank.

[The native branch macros](../computability/register-lower-single-peek.elf)
are finite `tm-table` values. Each reads one column's top payload,
returns to the starting guard without changing the tape, and stops
at one of two addresses. `slt-peek-run` constructs the corresponding
halting execution, and `slt-peek-reflect` identifies the exact final
configuration of any halting execution from a valid encoding. The
query tests the second column.

Load `register-lower-single-layout.elf`, `register-lower-single-travel.elf`,
and `register-lower-single-peek.elf` after the three-tape files.
[The native insertion macros](../computability/register-lower-single-push.elf)
push any of the three symbols onto any column. Their
[finite tables](../computability/register-lower-single-push-code.elf)
carry each displaced payload to the next row and then rewind to the
root. [The row step proof](../computability/register-lower-single-push-step.elf)
preserves the other columns, and the
[rewind and padding proofs](../computability/register-lower-single-rewind.elf)
account for both explicit and implicit blank rows. `slt-push-run`
constructs a halting run, and `slt-push-reflect` identifies the exact
final configuration of any halting run of the same insertion macro.
Load the rewind, push-code, push-step, and push files after the peek
file, with `turing-link.elf` available. Column deletion and compilation of
complete tables into a single tape remain open.
