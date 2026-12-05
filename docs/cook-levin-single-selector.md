# Forward selector for the encoded Cook–Levin output

`cls-sel-program-build` compiles a fixed finite-alphabet controller to the
ordinary ternary single-tape model. Its entry and the constant native
cost multiplier are fixed before an input tape is supplied.
[`cook-levin-single-output-selector.elf`](../computability/cook-levin-single-output-selector.elf)

`cls-sel-run` starts from the actual simulator tape and its
`cl-single-output-ready` witness for zero-based lane 13. It moves right
from the root, counts thirteen lane separators, passes the selected lane's
initial blank and packed bits, and stops on the first cell of their terminal
blank block. Every move preserves the scanned logical cell. The terminal
has a blank head marker for an empty word and an ordinary blank marker for
a nonempty word. The selected blocks are on its left, nearest first in
reverse bit order, followed by the lane's initial blank and the prefix of
the simulator tape.
[`cook-levin-single-output-blocks.elf`](../computability/cook-levin-single-output-blocks.elf)

The native run carries its exact tick count and a bound of
`10 · (alphabet index bound + 3) · (Cells + 1)`, where `Cells` counts the
explicit logical cells initially to the right of the root. The final
logical tape footprint, counting both stacks and the current cell, is
exactly `Cells + 2`. The generic alphabet compiler relates this logical
tape to the actual binary-block tape handed to the next phase.

Load the selector after the marked output projection, the output-blocks
signature, and `generic-alphabet-cost-correct.elf` in the project
configuration.

`cls-sel-project-sized` reuses the simulator's represented multitape
footprint to price this stage. It gives `Cells = footprint + arity + 1`,
accounting for one separator per lane and the final sentinel.
`cls-sel-input-size-unique` aligns that count with the selector run's
count for the same projection witness. Load this size bridge after the
selector, `multitape-cost-footprint.elf`, and `multitape-cost-word.elf`.
[`cook-levin-single-output-selector-size.elf`](../computability/cook-levin-single-output-selector-size.elf)

`cls-sel-envelope` starts with a native multitape run on a literal word
and a bound on its moving ticks. It projects the exact marked input
of the selector from the single-tape simulation's output and evaluates a
polynomial bounding that size. For arity `k`, literal length `n`, and
native moving-tick cap `F(n)`, the bound is `(n + k) + k F(n) + k + 1`.
The first term is the initial literal and blank work-tape footprint.
A native move can add at most one cell per tape. The last two terms
account for the tape separators and the final sentinel.

Load the envelope after the selector size bridge,
`cook-levin-single-runtime.elf`, and `poly-time-bound.elf`.
[`cook-levin-single-output-selector-envelope.elf`](../computability/cook-levin-single-output-selector-envelope.elf)
