# Atomic register operations on Turing tapes

[register-to-tm.elf](../computability/register-to-tm.elf) implements four
operations from the [structured register language](../computability/pr-register.elf)
as their own finite single-tape transition tables. A separate
[first-register copy macro](../computability/register-to-tm-copy.elf)
duplicates the first run while preserving the entire original bank.

A register bank is represented by consecutive unary runs starting at
the head. Each run consists of ones followed by a blank. A zero symbol
and an explicit guard blank end the bank. The portions before the head
and after the guard can hold scratch data. The guard ensures the bank
always has an explicit right neighbor, including for an empty bank.

- `empty` writes the sentinel and guard over the first two cells.
- `clear` pushes a blank to the left of the current word, making a new
  first register whose value is zero.
- `inc` pushes a one to the left of the word, lengthening its first run.
- `drop` scans right over the first run and its terminating blank.

The sequence file's `rrtm-atomic-correct` uses an atomic register evaluation and a tape
encoding of its input. It constructs a `tm-halts` derivation from state
zero to the first missing table row and a bank encoding of the
specified register result. Twelf checks the theorem for arbitrary
left and trailing scratch. The prepend operations may overwrite left
scratch, so routines that save a register across a subroutine need a
stronger frame invariant.

Load this file after `pr-register.elf`,
`pr-to-tm-compose.elf`, and `pr-to-tm-add.elf`, with their prerequisites.

[register-to-tm-sequence.elf](../computability/register-to-tm-sequence.elf)
compiles any straight-line program built from these five atoms. It recursively
[links](../computability/turing-link.elf) the subprogram tables, inserting
a two-row bridge that transfers control without altering the intermediate
bank. The guard invariant supplies the explicit right cell needed by the
bridge. The compiled machine starts in state zero and exits at its first
missing row, allowing programs to be linked again.

Twelf checks total compilation and `rrtm-sequence-correct`, which constructs
an actual halting run whose final bank matches any register evaluation of
a supported program. Copying deeper registers, saved frames, local evaluation, and loops are
outside this straight-line compiler. Copying a deeper register must keep
the other unary runs intact. A saved frame needs a different invariant
because current macros can alter left scratch. Local frames also need to
make an independent bank and restore the original. The repeat and until
forms need conditional control transfers and loop invariants for their
persistent counters and banks. Load the sequence file
after `register-to-tm-copy-bank.elf` and `turing-link.elf`.
