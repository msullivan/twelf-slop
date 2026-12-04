# Lowering structured registers to three stacks

The compiler represents a register by as many `one` symbols as its
value, followed by a blank. An active bank packs these registers in
tuple order on the first stack. The second stack saves registers and
banks across subprograms. The third stack holds intermediate copies.
The representation relates each bank to a word prefix, so the
correctness statements permit arbitrary tails on all three stacks.

## Stack programs

[The stack model](../computability/register-lower.elf) indexes stores,
edits, stack selectors, and programs by the same natural number `N`.
Each stack contains symbols from the Turing alphabet. A program can
perform simultaneous edits, sequence programs, or loop while the top
of a selected stack is `one`. Empty stacks and other top symbols end
the loop. Each edit keeps the stack, pushes a symbol, or pops a
specified symbol. The lengths of the store and edit vector agree by
construction. Selectors use `rl-head/here` and `rl-head/next`, so they
always refer to a stack in the store. At arity zero the empty edit
vector runs on the empty store, and no selector exists.

Twelf checks run determinism for every arity in an empty LF context.

```elf
rl-run-unique : rl-store-eq S T -> rl-run P S U -> rl-run P T V
                 -> rl-store-eq U V -> type.
%mode rl-run-unique +InputEquality +First +Second -OutputEquality.
%worlds () (rl-run-unique _ _ _ _).
%total D (rl-run-unique _ D _ _).
```

## Register compiler

Register lowering instantiates the stack model at `rl-three`.
The active, save, and scratch stack selectors abbreviate the first,
second, and third positions of the indexed store.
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

With `nat.elf`, `turing.elf`, and `partial-recursive.elf` available,
load the register and stack compiler signatures in this order.

1. `register-lower.elf`
2. `register-lower-macros.elf`
3. `register-lower-banks.elf`
4. `pr-register.elf`
5. `register-lower-compile.elf`
6. `register-lower-forward.elf`
7. `register-lower-reflection.elf`
8. `pr-register-correct.elf`
9. `pr-register-reflection.elf`
10. `register-lower-pr.elf`

## Finite transition tables

[Table compilation](../computability/register-lower-table.elf) places
each command at one address in a finite tree of instruction rows.
The table, each instruction, and each configuration share the program's
arity. A row applies a vector of stack edits, jumps, branches on a
selected top symbol, or stops. Its jump targets are absolute addresses. An address describes a
path in the tree, and an absent row stops the machine. The compiled
machine enters at the root and stops at the absent right child of the
root. A pop that expects the wrong symbol has no successor and cannot
serve as a halting step.

The [table correctness proofs](../computability/register-lower-table-proof.elf)
construct a halting table run from a stack execution, and recover a
stack execution and the final configuration from any halting run of
the compiled table. Reflection consumes a strict prefix of the
halting path at each command, including when a loop returns to its
own test. Both relations are total at every arity with the declared
inputs in an empty LF context.

```elf
rl-machine-forward : rl-machine-build Code T -> rl-run Code S U
                      -> rl-halts T (rl-conf/at rl-label/root S) (rl-conf/at rl-exit U)
                      -> type.
%mode rl-machine-forward +Build +Run -Execution.

rl-machine-reflect : rl-machine-build Code T -> rl-halts T (rl-conf/at rl-label/root S) End
                      -> rl-run Code S U -> rl-conf-eq End (rl-conf/at rl-exit U) -> type.
%mode rl-machine-reflect +Build +Path -Run -End.
```

The checked examples run an empty edit vector at arity zero and use a
loop to remove a one from the fourth stack at arity four. The examples
in [the partial-recursive compiler](../computability/register-lower-table-pr.elf)
run successor at zero and drain the first stack at arity three.
Its `rl-pr-machine` relation builds an `rl-table rl-three`.
`rl-pr-machine-forward` and `rl-pr-machine-reflect` compose table
correctness with partial-recursive evaluation.

Load `register-lower-table.elf`, `register-lower-table-proof.elf`, and
`register-lower-table-pr.elf` in that order after the stack compiler.

## Compiling to the generic tape model

[The multitape backend](register-multitape.md) compiles finite
`rl-table N` values to `mt-table N`. It places each stack on one tape
and emits ordinary rows of the [arity-indexed multitape model](multitape.md).
The preservation and reflection proofs recover the complete encoded
output store. Composing them with register lowering at arity three
gives both directions of halting and result agreement for
partial-recursive programs. The same pipeline reaches the ternary
single-tape model through the general multitape compiler.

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

With `turing-determinism.elf` and `turing-link.elf` available, load
`register-lower-tape-common.elf`, `register-lower-single-layout.elf`,
`register-lower-single-travel.elf`, and `register-lower-single-peek.elf`
in that order.
[The native insertion macros](../computability/register-lower-single-push.elf)
push any of the three symbols onto any column. Their
[length-indexed tables](../computability/register-lower-single-push-code.elf)
carry each displaced payload to the next row and then rewind to the
root. [The row step proof](../computability/register-lower-single-push-step.elf)
preserves the other columns, and the
[rewind and padding proofs](../computability/register-lower-single-rewind.elf)
account for both explicit and implicit blank rows. `slt-push-run`
constructs a halting run, and `slt-push-reflect` identifies the exact
final configuration of any halting run of the same insertion macro.
After the peek file, load `register-lower-single-rewind.elf`,
`register-lower-single-push-code.elf`, `register-lower-single-push-step.elf`,
and `register-lower-single-push.elf` in that order. Column deletion and
compilation of complete tables into a single tape remain open.
