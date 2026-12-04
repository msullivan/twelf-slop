# Indexed deletion in rectangular list matrices

`templates/list-delete-at.gelf` deletes one entry at a zero-based
index. The builder takes a length witness and a proof that the index
is below that length. It checks that the result has exactly one
fewer entry and that deletion at a fixed index gives a unique
result. The lookup laws preserve the positions before the deletion
and move positions after it down by one.

`templates/list-matrix-delete.gelf` uses that operation on the row
list for row deletion and on every row for column deletion. Row
deletion decreases the height by one and preserves the width.
Column deletion decreases the width by one and preserves the
height. The width witness applies even when there are zero rows.

`templates/list-matrix-delete-transpose.gelf` proves both exact
compatibility laws. Deleting row `I` and transposing gives the
same matrix as transposing and deleting column `I`. Deleting
column `I` instead gives row deletion at `I` after transposition.
Each theorem returns the transpose and deletion witnesses for one
shared result.

`templates/list-matrix-delete-lookup.gelf` transports surviving cells
in both directions. A row deletion changes only the row coordinate.
A column deletion changes only the column coordinate. Every result
cell has its exact source coordinate and unchanged value.

The bit instance tests deleting the first row or middle column
from a two-by-three matrix, swapping the deletion through transpose,
and tracking a surviving cell. It also checks that deleting a column
from an empty row list changes the recorded width. The generated
`build/list-matrix-delete.elf` follows rectangular matrix append.
