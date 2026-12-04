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

[The arbitrary guard meter](../computability/cook-levin-emit-guard-many-cost.elf)
uses the formula arity (M) as an upper bound on each runtime literal
index. A guard with (q) literals costs at most ((40q+7)(M+1))
ticks to write and restore, including the clause-list tag.
[The local clause meters](../computability/cook-levin-emit-body-cost.elf)
instantiate this cap for guarded unit and copy bodies. A unit takes
at most ((40q+35)(M+1)) ticks. A copy clause takes at most
((40q+59)(M+1)), and a guarded equality packet with both clauses
takes at most ((80q+119)(M+1)). The guarded equality cap can be
computed once for each static guard pattern and formula arity.
