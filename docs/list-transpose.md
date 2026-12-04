# Transposing rectangular list matrices

`templates/list-transpose.gelf` represents a rectangular matrix by
a list of rows and a shape witness that records the row count and
common row length. Transposition starts with empty output columns
and prepends each input row across those columns. For an input with
`R` rows of length `C`, the checked result has `C` rows of length
`R`. The width of an empty list of rows is supplied by its shape
witness. Thus a zero-by-`C` matrix transposes to `C` empty rows.

`templates/list-transpose-laws.gelf` checks that each transpose
derivation has both rectangular shape witnesses. It also checks that
every transpose can be reversed and that any two transposes of the
same shaped source give equal output. Together these prove that
transposing twice gives the original matrix. Neither the construction
nor the proofs need element equality.

`templates/list-transpose-lookup.gelf` expresses a cell as a row
lookup followed by a lookup within that row. A successful source
lookup at zero-based row `I` and column `J` gives the same value at
row `J` and column `I` after transposition, and every transposed
lookup has the corresponding source lookup. For a shape of
`R` by `C`, the lookup theorems also characterize the valid
coordinates by `I < R` and `J < C`.

The generated `build/list-transpose.elf` checks a two-by-three bit
matrix, its shifted cell lookup and exact round trip. It also checks
the round trip between a zero-by-three matrix and three empty rows.

[Rectangular matrix append](list-matrix-append.md) checks that transpose
exchanges horizontal and vertical joins and tracks cell origins.

[Indexed row and column deletion](list-matrix-delete.md) checks that
transpose swaps the deleted axis while preserving the deletion index.

[Rectangular matrix map and zip](list-matrix-map-zip.md) preserve the
matrix shape and commute with transpose at every cell.

[Exact rectangular slices](list-matrix-slice.md) certify both requested
dimensions and the two coordinate shifts to the original matrix.

[Rectangular point update](list-matrix-update.md) checks the unchanged-cell
frame and transposes an update by exchanging its row and column indices.

[Rectangular matrix multiplication](list-matrix-product.md) uses the
right operand's transpose to compute and certify row–column dot products.
