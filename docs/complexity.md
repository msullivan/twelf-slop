# Multitape simulation costs

[The footprint judgments](../computability/multitape-cost-footprint.elf)
count the explicitly represented cells of a source configuration.
Each tape contributes its left stack, right stack, and scanned cell.
Explicit blanks contribute to this count. Implicit blanks beyond the
stored boundary contribute when a move materializes them.

- `mc-move-size` bounds one tape's growth by one cell per write and
  motion, including stay.
- `mc-tick-size` bounds a moving tick of an `N`-tape machine by at
  most `N` additional cells in total.
- `mc-halts-size` constructs a checked proof that the final footprint
  of any halting derivation with `M` moving ticks is at most the
  initial footprint plus `M * N`. The stop leaves the footprint
  unchanged.

These bounds hold for every finite arity and all initial tape
representations. The judgments use Twelf's empty-world totality
checker. Load the footprint signature after `multitape.elf` and
`graph-finite.elf`, alongside their prerequisites. The second
dependency supplies arithmetic monotonicity and transitivity.

The compiler's complete running-time bound requires quantitative
bounds on the lengths of its native scan, edit, insertion, and
rewind paths in terms of the current footprint.
