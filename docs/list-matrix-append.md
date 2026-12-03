# Appending rectangular list matrices

`templates/list-matrix-append.gelf` builds horizontal joins by
appending corresponding rows. The matrices have equal heights and
the result width is the sum of their widths. Vertical joins use
ordinary append on the row lists. Matrices of equal width join to
a rectangle whose height is the sum of their heights.

`templates/list-matrix-append-transpose.gelf` proves both compatibility
laws. The transpose of a horizontal join is the vertical append of
the transposes, in operand order. The transpose of a vertical join
is the horizontal join of the transposes, in the same order. Each
theorem returns both derivations for the exact same output matrix.

`templates/list-matrix-append-lookup.gelf` classifies successful lookups
and transports cells in both directions. In a horizontal join, a left
cell keeps both coordinates and a right cell shifts by the left width
along the columns. In a vertical join, a top cell keeps both
coordinates and a bottom cell shifts by the top height along the rows.

The bit instance joins a two-by-one matrix with a two-by-two matrix,
checks both transpose laws, and tracks a cell from the right operand
to the bottom after transposition. It also checks that joining two
zero-row matrices adds their recorded widths, producing three empty
rows on transposition. The generated `build/list-matrix-append.elf`
follows `build/list-transpose.elf`.
