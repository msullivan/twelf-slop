# Primitive-recursive histories and tables

The history builder iterates a supplied primitive-recursive
step on a natural-number index, the encoded preceding history,
and a scalar environment. It stores each step's value in a
numeric list with the newest entry first. The trace witnesses
both the packed encoding and the actual object evaluations.
Every trace replays to the object loop, and every object loop
run reflects to a trace for its exact output.
[History builder](../computability/pr-course-history.elf)

Lookup uses a forward index. At any in-range index, the
numeric lookup returns the precise value of that earlier
step, together with witnesses for the earlier history and
step evaluation. [Lookup](../computability/pr-course-access.elf)

The grid builder nests these histories into a rectangular
table. A cell receives its column number, the encoded earlier
columns in its row, and an environment containing the row
number, the encoded earlier rows, and the width. An in-range
grid lookup recovers the exact cell evaluation and both
preceding histories. [Rectangular tables](../computability/pr-course-grid.elf)
