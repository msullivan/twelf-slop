# Verified addresses for the multitape macro graph

[`mf-plan-build`](../computability/multitape-finite-plan.elf)
compiles each source decision tree into a finite list of control units.
It returns a layout locating every row entry, read branch, action leaf,
edit, and rewind in the completed list. It also locates the common halt
unit at index zero. The source table determines the alphabet size and
which motions each edit can carry.

Load the shared planner after
[`multitape-marked-plan.elf`](../computability/multitape-marked-plan.elf),
which defines jump targets and entry maps.
[`mp-plan`](../computability/multitape-marked-plan-proof.elf) uses the shared
planner at three symbols. `mp-plan-layout` extracts its layout and halt
lookup for the ternary renderer and its exact-cost proofs.
