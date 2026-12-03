# Element-wise maps and exact zips of rectangular matrices

`templates/list-matrix-map.gelf` lifts an element relation to each
row of a list matrix. A total element-map builder gives a mapped
matrix of the original height and width. A cell and its mapped
value use the same row and column indices, and the proofs recover
the element-map witness in both directions. Transposition commutes
with mapping using the same chosen element witnesses, even if the
element relation admits multiple outputs.

`templates/list-matrix-zip.gelf` reuses exact list zip to pair
corresponding rows of rectangular matrices with equal heights and
widths. The output has those dimensions. At each coordinate its
entry pairs the two operand values, and a paired cell gives both
source lookups. The transpose of the zipped matrix is exactly the
zip of the two transposed matrices.

The bit-and-flag instance checks mapping and zipping a two-by-three
matrix, cell lookup in both directions, and both transpose laws.
It also checks that zipping zero-row matrices preserves the recorded
width, so transposing them gives the correct number of empty rows.
The generated `build/list-matrix-zip.elf` follows the matrix deletion
signature and uses the exact row zip from `build/list-combination.elf`.
