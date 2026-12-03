# Point update in rectangular list matrices

`templates/list-matrix-update.gelf` updates a single zero-based
row and column. A rectangular shape and proofs that both indices
are in range suffice to build the update and certify that its
dimensions are unchanged. Reading the updated cell returns the
replacement. The update also gives the original value, and
writing that value back restores the exact original matrix.

`templates/list-matrix-update-frame.gelf` proves that cells with
a different row or a different column remain unchanged at the
same coordinates. The frame works in both directions. The raw
decision procedure also works on a closed list of unequal-length
rows. It reports either a missing row or a missing column in
the selected row, and either witness rules out a successful
update at that point.

`templates/list-matrix-update-transpose.gelf` proves that updating
`(I,J)` and transposing gives exactly the same matrix as
transposing and updating `(J,I)`. The converse construction
recovers the source update from a transposed update. Uniqueness
of point update and transpose lets the equality theorem compare
independently constructed results.

The bit queries update cell `(1,2)` in a two-by-three matrix,
check unchanged cells in another row and another column, and
compare the two orders of update and transpose. They also exercise
the raw decision's successful, missing-row, and missing-column
cases. The generated `build/list-matrix-update.elf` follows the
matrix slicing signature and uses the existing generic list update.
