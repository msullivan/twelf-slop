# Global shifts of Cook–Levin transition clauses

The compiler initially builds transition clauses for two adjacent rows in isolation. A tableau shift puts those two rows after a prefix of new columns. The checked theorems `cl-action-shift-global`, `cl-step-tape-shift-global`, and `cl-step-control-shift-global` build the corresponding compiler derivations for the *exact* CNF returned by the shift. They preserve clause order and literal order, including the order of frame-copy implications, constant writes, guarded body clauses, blank/zero/one actions, candidate head positions, and source states.

`cl-transition-shift-global` combines these results with the transition's two row views and each row's control/tape split. Its `cl-shifted-transition` result includes the four original-to-global view witnesses and a control derivation for the given global formula. The literal-wise shift is unique as an ordered CNF, which makes the result usable by exact packed encoding.

`cl-shifted-transition-indexed` gives consecutive zero-based numbering of the four global views. If the full row width is `J`, its control width is `K`, and the shift offset is `O`, the new control and tape begin at `O` and `O + K`. The old control and tape begin at `O + J` and `O + (K + J)`. The numeric theorem returns addition derivations for these relationships. The new row comes first because that is the compiler's pair order.

## Load order

After `cook-levin-emit-frame-copy.elf` and `cook-levin-transition-cnf.elf`, load the following files in order.

1. [Offset and consecutive view numbering](../computability/cook-levin-global-shift-views.elf)
2. [Ordered clause and formula shifts](../computability/cook-levin-global-shift-cnf.elf)
3. [Exact action, tape, control, and full transition shifts](../computability/cook-levin-global-shift-transition.elf)
4. [A checked nonzero-offset transition](../computability/cook-levin-global-shift-examples.elf)

After [native action geometry](../computability/cook-levin-emit-action-geometry.elf), load [`cook-levin-global-shift-geometry.elf`](../computability/cook-levin-global-shift-geometry.elf). The theorem `cl-shifted-action-geometry` turns the numbered transition into the runtime geometry expected by a native action packet. It gives both tape upper endpoints as the respective tape bases plus the full tape width. The example checks an old-row base of five and a final upper endpoint of nine.
