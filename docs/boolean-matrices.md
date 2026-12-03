# Boolean matrices and finite relations

`math/boolean-matrix.elf` represents a finite relation by a
rectangular vector of bit-vector rows. Both dimensions are indexed.
The relational image joins the rows of all selected source elements.
Matrix multiplication applies this operation to each row of the first
matrix under the second.

`math/boolean-matrix-correct.elf` checks pointwise correctness.
Membership in a relational image is equivalent to having a selected
related source. A product entry is selected exactly when some bounded
intermediate index gives an enabled entry in each operand. The two
backward theorems return the corresponding witnesses.

Load both signatures in this order after
`math/finite-powerset-image-membership.elf`.
