# Mixed tape-window writer costs

[The checked window cost relations](../computability/cook-levin-emit-window-cost.elf)
account for the structured programs that emit a transition's copy
slices and finite local update. Given costs of the four component
runs, the whole mixed window takes at most their sum plus seven
multitape ticks. This includes four sequencing jumps and the edit
that exposes the left width.

A guarded copy of (W) columns with per-column packet cap (B)
takes at most (W(B+6)+2) ticks. A local-mask body of (K) columns
takes at most (K(B+9)+3) ticks. These cap witnesses carry the
actual structured runs and account for the cursor edits and tests.
The fixed pair adjustment of displacement (K) has exact cost
(4K+1). The local cap hypotheses can be instantiated with bounds
for the guard and clause writer at the applicable variable indices.
