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
`register-lower-pr.elf` in that order. The existing single-tape
`tm-table` model requires a further tape encoding and simulation.
