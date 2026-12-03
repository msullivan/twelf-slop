# Notes on the former direct unary-bank compiler

The direct compiler represented a register bank as consecutive unary
runs, each ending in a blank, followed by a zero sentinel and a blank
guard. It took a bank directly under the head and left the result
under the final head. The invariant preserved the exact tape suffix
beyond the guard through local frames and saved-register operations.

To clone a bank, it copied the last register first and prepended each
copy. The next source register was one position to the left, but the
new copy shifted the original bank one position to the right. These
effects cancel, so every copy can use the same static index.

The direct compiler also used a finite compactor to discard a saved
region. Each pass shifted the live prefix right by carrying the
previous cell in the control state. The rightmost sentinel, guard,
and suffix stayed fixed.

The maintained [register backend](register-multitape.md) uses the
general multitape compiler and its encoded tape interface. The
[finite-alphabet compiler](generic-alphabet-tm.md) still uses the
shared [tape sweeps](../computability/turing-sweeps.elf) and
[halting-prefix cancellation](../computability/turing-determinism.elf).
