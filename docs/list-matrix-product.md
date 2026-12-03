# Rectangular list matrix multiplication

`templates/list-matrix-product.gelf` computes dot products over a
supplied carrier, zero, and total addition and multiplication
relations. It transposes the right matrix to obtain columns, then
computes one dot product for each left row and right column. Each
dot product multiplies a left entry by a right entry in that order,
then adds the products with the supplied zero as the empty sum.

Multiplying an (H)-by-(K) matrix by a (K)-by-(W) matrix gives
an (H)-by-(W) matrix. The shape theorem certifies all three shapes
from every product derivation. The shape includes the width of an
empty matrix.

`templates/list-matrix-product-lookup.gelf` proves that every
successful product lookup at `(I,J)` comes from a dot product of
left row `I` and right column `J`, with both index witnesses. The
Boolean instance multiplies a two-by-three matrix by its transpose
and checks a cell of the two-by-two result.
