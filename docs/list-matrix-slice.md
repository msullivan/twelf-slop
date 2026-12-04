# Exact rectangular matrix slices

`templates/list-exact-slice.gelf` uses the standard list split to
construct a contiguous slice at a zero-based start and width. The
builder requires a proof that the exclusive end is within the source
length, so the slice always has the requested width. For a lookup at
local index `K`, the corresponding source index is start plus `K`.
The reverse lookup requires that `K` be below the slice width.

`templates/list-matrix-slice.gelf` applies exact slicing to the row
list and then to each selected row. The builder takes bounds for
both half-open intervals and returns a rectangle of the requested
height and width. Independent theorems give the shapes of row-only
and column-only slices. The stored source width is part of the
slice witness even when the source or result has zero rows.

The cell transport theorems work in both directions. The value at
local row `I`, column `J` is the source value at `rowStart + I`,
`columnStart + J`. Reverse transport takes local bounds and exact
index sums.

The bit example takes the last row and last two columns of a
two-by-three matrix and tracks local cell `(0,1)` back to `(1,2)`.
The queries also check zero-height and zero-width slices at the
final boundaries. The generated `build/list-matrix-slice.elf`
follows the list matrix operations.
