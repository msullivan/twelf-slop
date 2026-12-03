# Time bound for finite-alphabet compilation

The finite-alphabet compiler encodes a one-tape machine with `K+1` symbols on a native ternary tape. For `W = K+3`, a simulated moving tick uses at most `9W` native moving ticks. A simulated stop uses at most `10W` native ticks, including its final stop. These bounds apply at every encoded configuration, including moves into the implicit blank ends of the tape. The multiplier depends only on alphabet size.

The total theorem `ac-preserve` constructs an exactly timed native halting run and its final tape certificate from an exactly timed source halting run. For source time `S`, it proves the native time is at most `10WS`. Both times include the final stop. The total theorem `ac-native-upper` proves the same bound for any observed native halting run from that encoding by using uniqueness of the native execution count.

The proof is checked in the following order.

- [generic-alphabet-cost-path.elf](../computability/generic-alphabet-cost-path.elf) develops native path counts, additive budgets, and exact counts for the generated write and keep chains.
- [generic-alphabet-cost-motion.elf](../computability/generic-alphabet-cost-motion.elf) bounds installation of a blank block, motion across existing or newly installed blocks, and completion of a native move.
- [generic-alphabet-cost-decode.elf](../computability/generic-alphabet-cost-decode.elf) bounds a scan of the alphabet code and the rewind to the action entry. Together these use at most `2W` ticks.
- [generic-alphabet-cost-step.elf](../computability/generic-alphabet-cost-step.elf) checks the per-tick compiler simulation, including dispatch and the case of a missing row.
- [generic-alphabet-cost-correct.elf](../computability/generic-alphabet-cost-correct.elf) sums the per-tick budgets along a halting derivation.
