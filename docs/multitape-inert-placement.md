# Inert tape insertion

`mi-table-build` inserts a tape at a designated position in an
arbitrary native multitape table. The generated scanning branch
chooses an edit that writes the extra tape's scanned symbol back
at the same head position. The original action, state transition,
and tape order are preserved.

`mi-halt-lift` lifts a complete native run with its moving-tick
count. The inserted tape is identical at each step, including its
head and both stacks. The source stop remains one final stop tick.

`mi-program-build` composes insertions using a plan that records
their positions. `mi-placement-build` instantiates the placements
with whole tapes, and `mi-program-halt` lifts the halt and count.
The compiler depends on the positions and original table, while the
inert tapes can have arbitrary contents when the lifted run starts.
The checker includes a moving one-tape run surrounded by two inert
tapes with different nonblank contents.

For structured stack programs, `ri-program-build` uses the same
placement plan to shift head tests and insert keep edits before
native compilation. `ri-placement-build` inserts arbitrary stack
values, and `ri-program-run` preserves both the structured and
weighted instruction counts of the given run. This form avoids
constructing a larger native scanning tree when the program is still
structured.
