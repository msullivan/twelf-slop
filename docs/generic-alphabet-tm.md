# Single-tape machines over arbitrary finite alphabets

[generic-alphabet-tm.elf](../computability/generic-alphabet-tm.elf)
uses the [indexed model's tape representation](indexed-tm.md) for a
two-way infinite tape with an alphabet of size `K + 1`. The symbols
are `fin (nat/s K)`, and the first is blank. The two tape stacks list
cells nearest to the head first. Popping a missing tape cell uses
the indexed pop judgment with the first symbol as its blank.

The transition compiler's source tables retain natural-number
addresses and explicit rows of `K + 1` transitions. Lookup, actions,
ticks, and halts specialize the shared [assembly semantics](../computability/tm-assembly.elf)
to one tape with the first symbol as blank. A missing state halts.

Load this file after `turing.elf`, `indexed-tm.elf`, `tm-assembly.elf`,
and `partial-recursive.elf`.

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
`turing-sweeps.elf`, and the motion lemmas after the assembler.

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

[The handler](../computability/generic-alphabet-tm-handler.elf)
restores the original guard and either stops with exactly the old
tape or moves to the encoded next source cell. The handler layouts can
be placed before any suffix without changing their absolute addresses.
[The decoder](../computability/generic-alphabet-tm-page.elf) temporarily
replaces the leading guard with native blank, then reads to the one
bit. Its selected handler restores the guard before executing.

[The compiler](../computability/generic-alphabet-tm-compile.elf) checks
`gat-compile` for every source table. Valid source states retain their
numbers as native entry states. An entry stub goes to its decoder
page. Source states beyond the explicit table enter one shared native
stop row. [The step theorem](../computability/generic-alphabet-tm-step.elf)
checks `gat-encode-build` for every configuration and verifies
`gat-step-simulate` for every source tick. A source move induces a
nonempty native path to an encoding of the next state and tape. A
source stop induces a finite native path and a stop on the same coded
tape.

Load the handler, layout, page, compiler and step files in that order
after the move compiler.

## Termination and result agreement

[generic-alphabet-tm-correct.elf](../computability/generic-alphabet-tm-correct.elf)
checks the two directions for all finite source tables.

- `gat-preserve` takes a compile certificate, an encoded initial
  configuration, and a source `gat-halts` derivation. It constructs a
  native `tm-halts` derivation whose final tape encodes the source
  result tape according to `gat-final`.
- `gat-reflect` takes a compile certificate, an encoded initial
  configuration, and an arbitrary native `tm-halts` derivation. It
  reconstructs a source halting run and a certificate matching its
  final tape to the actual native halt tape. Each source move starts
  with a native move, so the proof consumes part of the given native
  derivation on each recursive call.

The compiler starts each valid source state at the same numbered
native state. At halt the source state comes from the reconstructed
source run, and the native state is the selected stop row. The entire
abstract tape, including the position of the head and the contents to
its left and right, is encoded at the native halt. A concrete query
exercises a nonblank write, rightward allocation, and a missing-state
halt.

Load the correctness file after the step theorem and
`turing-determinism.elf`.

## Bounded source tables

`gti-compile-build` compiles any legacy finite-alphabet source table
with `S` rows and `A` symbols to `it-sttm (S + 1) A`. Old state
ordinals below `S` retain their addresses. Every larger ordinal maps
to the appended all-stop state. The symbol indices and both tape
stacks are shared, so the configuration conversion keeps every
recorded cell, including explicit blanks.

`gti-halts-forward` and `gti-halts-reflect` are total in closed worlds.
The first turns a legacy halting run into an indexed one. The second
turns any indexed halting run on a given encoded launch into a legacy
one. Both return the final configuration correspondence and a common
tick count including the final stop. Reflection uses the original
legacy launch and branch targets to recover the actual legacy endpoint
even though all out-of-range state addresses share one indexed state.

Load `indexed-tm-generic.elf` after `generic-alphabet-tm.elf` and
`indexed-tm-generic-correct.elf` after the embedding and
`indexed-tm-determinism.elf`. The checked example uses a four-symbol
alphabet and jumps to a missing address. It takes two ticks in
both models, preserving an explicitly recorded blank.

## Indexed caller interface

`gac-compile-build` accepts an indexed one-tape source with its first
symbol designated blank and with left, right, or stop actions. The
`gie-compatible` witness records these two conditions. The result is an
indexed ternary one-tape machine with a constructed state bound.
`gac-input-build` builds its encoded launch from any bounded source
configuration. `gac-preserve` and `gac-reflect` relate its halting runs
and exact encoded final configurations to the indexed source runs.

The construction erases the source's finite bounds internally for the
existing finite-alphabet compiler. The erasure uses exact state ordinals
and shares the indexed tape representation, preserving one tick in
both directions. It rebuilds the target's indexed bounds through the
legacy ternary embedding. The caller-facing compile, input, and halting
judgments all use indexed machines and configurations.

Load `indexed-tm-generic-erase.elf` after `indexed-tm-generic.elf`,
then `indexed-tm-generic-erase-correct.elf`. Load
`indexed-tm-generic-ternary.elf` after those files, the
finite-alphabet compiler correctness file, and the [indexed ternary
multitape embedding](indexed-tm-multitape.md) and its witness builders.
