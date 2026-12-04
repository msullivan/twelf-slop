# Rectangular list matrix multiplication

`templates/list-matrix-product.gelf` computes dot products over a
supplied carrier, zero, and total addition and multiplication
relations. It transposes the right matrix to obtain columns, then
computes one dot product for each left row and right column. Each
dot product multiplies a left entry by a right entry in that order,
then adds the products with the supplied zero as the empty sum.

Multiplying an `H × K` matrix by a `K × W` matrix gives
an `H × W` matrix. The shape theorem certifies all three shapes
from every product derivation. The shape includes the width of an
empty matrix.

`templates/list-matrix-product-lookup.gelf` proves that every
successful product lookup at `(I,J)` comes from a dot product of
left row `I` and right column `J`, with both index witnesses. The
Boolean instance multiplies a two-by-three matrix by its transpose
and checks a cell of the two-by-two result.

## Identity matrices

`templates/list-matrix-identity.gelf` builds square identity matrices
by extending the previous identity with a first row of one followed
by zeros and prepending zero to every remaining row. The identity
transposes to itself.

`templates/list-matrix-identity-laws.gelf` constructs both identity
products with the original matrix as their exact result. A left
identity uses the matrix's height, and a right identity uses its
width. These proofs use supplied laws witnessing the two additive
zero laws, multiplication by zero on either side, and multiplication
by one on either side. The core product construction only needs the
total operations. The identity proofs do not assume commutativity.

When the scalar operations each have a unique result,
`templates/list-matrix-product-unique.gelf` proves that dot
products and entire matrix products have unique results.
`templates/list-matrix-identity-unique.gelf` then proves that
every product derivation with either identity returns the original
matrix. The Boolean query computes both identity products via the
ordinary product builder and checks the resulting equalities.

The bit queries also check a zero inner dimension. Multiplying a
two-by-zero matrix by a zero-by-three matrix yields a two-by-three
zero matrix, with the empty dot-product witness at each cell.

## Dot-product distribution

`templates/list-matrix-dot-distribution.gelf` proves that dot
products distribute over pointwise addition in either input. The
proof uses scalar distributivity to separate the head products,
then reorders the four resulting terms using associativity and
commutativity of addition. Each multiplication keeps its left and
right operands in their original order.

## Associativity

`templates/list-matrix-dot-compose.gelf` proves that a row, a matrix,
and a column can be multiplied in either association. Prepending a
row to the middle matrix adds one scaled term to the intermediate
row. The proof distributes the final dot product over that sum
and moves the left scalar factor outside its own dot product.
The multiplication law rebrackets the scalar factors in their
original order.

`templates/list-matrix-assoc.gelf` uses the row-and-column result at
each output position. Given `AB`, `BC`, and `(AB)C`, it
constructs `A(BC)` with precisely the same output. The equality
theorem compares that derivation with any independently computed
`A(BC)`. The theorem uses deterministic scalar operations,
commutative and associative addition, associative multiplication,
zero laws, and distributivity. It includes matrices with zero
dimensions. The Boolean query independently computes both
associations of a two-by-three matrix, its transpose, and the
original matrix.

## Matrix addition and distributivity

`templates/list-matrix-add.gelf` adds rectangular matrices
entry by entry. The builder takes two shape certificates with
equal height and width and returns a sum of that same shape.
Transposition preserves the pointwise addition relation.

`templates/list-matrix-distribute.gelf` uses the dot-product
laws to show that `A(B+C)` is a sum of `AB` and `AC`, and
`(A+B)C` is a sum of `AC` and `BC`.
`templates/list-matrix-add-unique.gelf` gives exact equality to
an independently derived result sum when scalar addition has
a unique result.

`templates/list-matrix-zero.gelf` builds zero matrices of any
shape and proves that transposition exchanges their dimensions.
`templates/list-matrix-absorption.gelf` proves that every
product with a zero operand has zero entries and agrees exactly
with the zero matrix of the product's dimensions. The Boolean
queries check both distributive equalities with rectangular
operands and compute products with zero on either side.

## Transpose of a product

`templates/list-matrix-product-transpose.gelf` proves
`(AB)^T = B^T A^T` for rectangular matrices over commutative
scalar multiplication. A column of `AB` becomes a row of
`B^T A^T` by swapping the two arguments of each dot product in
that column. The exact equality theorem compares the transposed
result with any independently computed reversed product.
A Boolean query checks the result for a two-by-two matrix
multiplied by a two-by-three matrix.

## Square matrix semiring

For a fixed `N`, use matrices with a
`list-matrix-rect-EL M N N` shape certificate. The builders for
addition and multiplication return this same shape. The zero
builder at `N, N` supplies the additive identity, and the
identity builder at `N` supplies the multiplicative identity.

`templates/list-matrix-add-laws.gelf` supplies the additive
monoid laws. Its commutativity and identity theorems produce sum
derivations with the original result, and its associativity
theorem equates independently computed sums. The preceding
templates supply multiplication associativity, identity,
distributivity, and absorption. These laws also hold at size
zero. The square semiring laws use the original scalar semiring
assumptions, including associativity of scalar multiplication.
Scalar commutativity for the transpose law is a separate input.

## Block products

`templates/list-matrix-block.gelf` splits a dot product at a
shared append boundary. The theorem says the joined dot product
is the sum of the two corresponding dot products. It uses
associativity of scalar addition and preserves the order of
scalar multiplications.

If `A` and `B` have widths `K` and `L`, and `C` and `D`
have heights `K` and `L`, then multiplying the horizontal
join `[A B]` by the vertical join `[C; D]` gives `AC + BD`.
The shared input dimension is `K + L` and the result has the
common outer height and width. The exact-equality theorem also
ties the result to a separately computed sum.

`templates/list-matrix-product-joins.gelf` handles joins on
outer dimensions. A vertical join of left factors yields a
vertical join of the two products, with the sum of their
heights and their common width. A horizontal join of right
factors yields a horizontal join of the two products, with their
common height and summed widths. These laws can be applied
together to compute each quadrant of a product of two block
matrices. The Boolean queries exercise an unequal inner split
and both outer joins.

## Kronecker product

`templates/list-matrix-kronecker.gelf` replaces each entry of
`A` with the corresponding left scalar multiple of `B` and
joins the blocks in row-major order. The dimensions multiply
independently, and every product derivation has this shape.
`templates/list-matrix-kronecker-lookup.gelf` proves both
directions of the cell correspondence. A cell at
`(i·height(B) + k, j·width(B) + l)` is the scalar product
of `A[i,j]` and `B[k,l]) in that order. Looking up a product
cell recovers both original cells and the two arithmetic
index certificates.

`templates/list-matrix-kronecker-transpose.gelf` constructs
`(A ⊗ B)^T` as `A^T ⊗ B^T`, including when an operand has a
zero dimension. Transposing preserves the order of the scalar
factors. `templates/list-matrix-kronecker-unique.gelf` equates
independently derived results when scalar multiplication is
deterministic. The Boolean query checks cell `(4,2)` in a
six-by-six product, recovers its source cells, and computes
both sides of the transpose identity.

`templates/list-matrix-kronecker-dot.gelf` proves the mixed
dot-product law for Kronecker vectors. The dot product of
`a ⊗ b` and `c ⊗ d` is the scalar product of `a·c` and
`b·d`. The proof splits each input at its exact block length,
uses scalar commutativity to pair the factors, and uses both
distributive laws to combine the sums.

`templates/list-matrix-kronecker-mixed.gelf` uses that dot law
to transport each entry of `(AC) ⊗ (BD)` to the corresponding
entry of `(A ⊗ B)(C ⊗ D)`. Its row and column witnesses keep
the same outer and inner indices through the matrix and vector
representations. For factors of shapes `H × K`, `I × L`,
`K × W`, and `L × V` in the order `A, B, C, D`, both
results have shape `(H·I) × (W·V)` and the left-hand
multiplication has inner dimension `K·L`.

`templates/list-matrix-kronecker-mixed-equality.gelf` uses
rectangular cell extensionality to prove equality of the full
matrix terms, including when a dimension is zero. Scalar
multiplication must commute for the mixed-product identity.
The Boolean query computes both sides with alternating
two-by-three and three-by-two factors and checks equality.

## Square matrix powers

`templates/list-matrix-power.gelf` defines the zeroth power
as the identity and each successor power by left multiplication
by the base. It gives the exact square shape and proves
determinacy, the first-power law, and exponent addition.
Given `p + q = r`, any independently derived product of the
powers at `p` and `q` equals the power at `r`.
The Boolean example computes the first, second and third powers
of a two-by-two matrix and compares the third with the product
of the first and second.

`templates/list-matrix-power-walk.gelf` gives a weighted walk
interpretation for a square adjacency matrix. A walk sum at
length zero is one for equal endpoints and zero otherwise.
For a positive length, it uses the full adjacency row in
vertex order. For each first step, it multiplies the edge
weight by the remaining walk sum, with the edge on the left,
and sums all the resulting terms. A zero-weight entry can
represent an absent edge.

The interpretation is checked in both directions. Each power
cell produces the exact-length walk sum, and an independently
derived walk sum gives a cell of the same value in any
derivation of that power. Both endpoints must be in range.
The Boolean two-cycle example checks that one step reaches the
other vertex and two steps return to the starting vertex.

## Trace

`templates/list-matrix-trace.gelf` computes the trace of a
square matrix by summing its diagonal, with zero for the empty
matrix. Each derivation certifies the matrix's square shape.
`templates/list-matrix-trace-cyclic.gelf` proves that the
scalar result is unique under deterministic addition.

For compatible rectangular factors `A` and `B`, the traces of
`AB` and `BA` are equal under a commutative scalar semiring.
The proof identifies a trace with the sum of the entrywise
products of `A` and `B^T`. The same scalar terms appear with
the factors swapped in the sum for `BA`. The total-sum law in
`templates/list-matrix-total-sum.gelf` certifies regrouping
the terms by columns instead of rows. The Boolean queries
check products of different square sizes and check both orders
when one factor has zero rows.

## Diagonal matrices

`templates/list-matrix-diagonal.gelf` builds a square matrix
from its diagonal list and proves it transposes to itself.
Its trace is exactly the sum of the list. The trace and list
sum derivations can be converted in either direction.

`templates/list-matrix-diagonal-product.gelf` proves that the
product of two equal-size diagonal matrices is diagonal, with
the corresponding entries multiplied in their original order.
`templates/list-matrix-diagonal-power.gelf` proves that
taking any natural power raises each diagonal entry to the same
scalar exponent. The zeroth power gives a diagonal of ones.
The lookup theorems return the exact indexed scalar product or
power, and classify every off-diagonal cell as zero. These
results do not require commutative multiplication. Boolean
examples check a product of disjoint diagonals, a square, a
zeroth power and its diagonal behavior, and a trace.

## Direct sums

`templates/list-matrix-direct-sum.gelf` puts the two input
matrices on the diagonal of a rectangular block matrix and
fills the off-diagonal blocks with zeros. Its dimensions are
the sums of the corresponding input dimensions. The lookup
theorems give the four quadrant cases in both directions.
Original lower and right indices are shifted by the first
block's height and width respectively.

`templates/list-matrix-direct-sum-transpose.gelf` constructs
the transpose as the direct sum of the transposed blocks.
`templates/list-matrix-direct-sum-product.gelf` proves
`(A ⊕ B)(C ⊕ D) = (AC) ⊕ (BD)` with exact rectangular
dimensions and independent product derivations. The proof
uses the dot products in each quadrant and the scalar zero
laws. `templates/list-matrix-direct-sum-power.gelf` proves
that the direct sum of square identities is an identity and
`(A ⊕ B)^p = A^p ⊕ B^p` for every natural exponent.
The Boolean queries compare independent products and powers
and check a zero cell across the block boundary.

## Traces of block and Kronecker products

`templates/list-matrix-direct-sum-trace.gelf` proves that
only the square diagonal blocks contribute to the trace of a
matrix split into four blocks. For square direct sums, this
gives `tr(A ⊕ B) = tr(A) + tr(B)` and
`tr((A ⊕ B)^p) = tr(A^p) + tr(B^p)` at every natural exponent.

`templates/list-matrix-kronecker-trace.gelf` proves
`tr(A ⊗ B) = tr(A)tr(B)` for square factors. Its recurrence
splits off the first diagonal block, whose trace is the first
entry of `A` times `tr(B)`. The proof preserves the scalar
factor order. Both developments compare independent trace
derivations and include Boolean examples.

`templates/list-matrix-kronecker-power.gelf` proves
`(A ⊗ B)^p = A^p ⊗ B^p` over a commutative scalar semiring.
The zeroth-power case uses the exact Kronecker product of
identities and the successor case uses the mixed-product law.
`templates/list-matrix-kronecker-power-trace.gelf` then
equates the trace of that power with `tr(A^p)tr(B^p)`.
A Boolean example checks exponent zero and compares both the
matrices and their traces at exponent two.

## Two-by-two determinants

`templates/list-matrix-determinant-two.gelf` computes
`ad - bc` for a two-by-two matrix over a supplied commutative
ring. The subtraction witness checks that adding `bc` to the
result gives `ad`. The determinant is unique, and the
transpose has the same determinant.

`templates/list-matrix-determinant-two-product.gelf` proves
`det(AB) = det(A)det(B)` for two-by-two matrix products,
including independently evaluated determinants. The scalar
proof expands the two terms of `det(AB)`, identifies the
common terms, and reconstructs the product of the two
determinants from the remaining terms. The checked two-element
ring instance uses XOR for addition. Its examples include
products with determinant one and with determinant zero.

## Two-by-two adjugates and inverses

`templates/list-matrix-adjugate-two.gelf` constructs the
adjugate by exchanging the two diagonal entries and negating
the off-diagonal entries. Over a commutative ring, either
product of a matrix and its adjugate equals its determinant
times the identity.

`templates/list-matrix-inverse-two.gelf` uses a supplied
reciprocal witness for a nonzero determinant to scale the
adjugate. Multiplying by the resulting inverse on either side
gives exactly the two-by-two identity, including when the
products are evaluated independently.
`templates/list-matrix-inverse-two-obstruction.gelf` proves
that a matrix with determinant zero admits neither one-sided
inverse over a field with distinct zero and one. The
two-element field examples check both identity products of
an invertible matrix and both adjugate products of a singular
matrix.

`templates/list-matrix-two-inverse-laws.gelf` works with any
two-by-two inverse certified by exact matrix products. It proves
that a left and a right inverse must coincide, inverses reverse
matrix multiplication order, and the transpose of an inverse is
the inverse of the transpose. A nonzero determinant constructs a
two-sided inverse. Either one-sided inverse forces the determinant
to be nonzero and can therefore be certified on both sides. The
two-element field examples compare independent inverse computations
for a product and a transpose.

## Three-by-three determinants

`templates/list-matrix-determinant-three.gelf` computes the
three-by-three determinant as the three even permutation terms
minus the three odd permutation terms. It proves that the
result is unique. `templates/list-matrix-determinant-three-laws.gelf`
proves invariance under transpose and vanishing when the first
two rows are equal.

`templates/list-matrix-determinant-three-laplace.gelf` relates
the six-term calculation to first-row Laplace expansion into the
three two-by-two minors. The middle cofactor is represented by
exchanging the two columns of its minor to obtain the negative
sign. The two-element field examples compare determinants under
transpose and independent minor evaluation, and check a repeated
row matrix.

## Three-by-three adjugates

`templates/list-matrix-adjugate-three.gelf` builds the
adjugate by transposing the matrix of signed two-by-two
cofactors. The checked right product gives the determinant
on the diagonal and zero off the diagonal. Its proof rotates
the rows and applies Laplace expansion. Off-diagonal entries
are expansions of matrices with a repeated row.

`templates/list-matrix-adjugate-three-left.gelf` transports
the signed minors under transpose and uses the right identity
to prove the left identity. Both ordinary matrix products
equal the determinant times the identity across independently
derived products. Two-element field queries check both orders
for a determinant-one matrix and a singular matrix.

## Three-by-three inverses

`templates/list-matrix-inverse-three.gelf` constructs a
three-by-three inverse from a nonzero determinant by multiplying
each adjugate entry by the determinant's reciprocal. Both
ordinary products equal the identity, including when they are
evaluated independently. `templates/list-matrix-scale-product.gelf`
proves the scalar scaling law for any compatible rectangular
product. The right-factor law uses commutative multiplication.
The two-element field example checks both identity products.

## Arbitrary-size determinant by permutation ranks

`templates/list-matrix-leibniz.gelf` computes the Leibniz
determinant of a square matrix of any size. It visits every
factorial rank in order, uses the checked unranking theorem
to obtain the corresponding permutation, and multiplies the
selected entries in row order. The checked inversion parity
places each product in the even or odd sum. The determinant
is the even sum minus the odd sum.

The term-lookup theorem locates the contribution of any
certified permutation at its factorial rank. The existing
factorial rank functionality and injectivity give a unique
rank for each permutation and a unique permutation at each
rank. The two-element field examples check the empty
determinant and compare the general computation with the
six-term formula on singular and nonsingular three-by-three
matrices.

The generic `list-matrix-leibniz-two-eq` and
`list-matrix-leibniz-three-eq` theorems in
`templates/list-matrix-leibniz-specialize.gelf` compare any
computed Leibniz determinant with any explicit formula
witness for the same two-by-two or three-by-three matrix.
Both theorems give exact scalar equality. The proofs use
the complete factorial rank and parity census in
`math/comparison-small-permutation-census.elf`, with two
ranks at size two and six ranks at size three. The
comparison works over the supplied scalar operations
and laws and is instantiated over the two-element field.

The generic transpose correspondence in
`templates/list-matrix-leibniz-transpose.gelf` identifies
matching factors in a pair of Leibniz terms. If permutation
(P) selects column (J) at row (I), its inverse selects
column (I) at row (J) of the transpose. The theorem
returns both cell witnesses and exact equality of their
entries.

The inverse map on factorial ranks is total, functional, and
involutive. `matrix-leibniz-inverse-rank-terms` retrieves both
terms and gives them the same inversion parity.
`matrix-leibniz-transpose-term-eq` proves their scalar products
are equal under associative, commutative multiplication. It
gathers the transposed factors by the source permutation and
uses the checked adjacent-swap factorization to preserve their
product.

`list-matrix-leibniz-transpose-eq` in
`templates/list-matrix-leibniz-transpose-sum.gelf` proves
that any two independently evaluated Leibniz determinants
of a square matrix and its transpose are exactly equal.
The proof pads each opposite-sign contribution by zero
to form two vectors of summands. The self-inverse index
table in `math/vector-permutation-inverse-table.elf`
reindexes both vectors. Associative, commutative addition
preserves their sums, and cancellation identifies the
differences. A checked example independently evaluates a
three-by-three matrix and its transpose over the
two-element field.

## Determinants with duplicate rows

`list-matrix-leibniz-duplicate-rows` proves that an independently
evaluated Leibniz determinant of any square matrix is zero
when two strictly ordered row indices pick the same row.
`templates/list-matrix-leibniz-duplicate-rows.gelf` constructs
the odd row symmetry from the indexed row lookups, including
nonadjacent rows. Right-composition by that symmetry pairs
factorial ranks. The paired permutations have the same
scalar product and opposite inversion parity, so reindexing
the odd sum gives exactly the even sum. The proof uses
addition and cancellation and applies in characteristic two.
A checked example uses a three-by-three matrix with equal
first and third rows over the two-element field.

## Row linearity of the Leibniz determinant

`list-matrix-leibniz-row-add` in
`templates/list-matrix-leibniz-row-add.gelf` proves
additivity in any one row. Its input row relation certifies
that all other rows agree and that the selected row of the
third matrix is the pointwise sum of the selected rows of the
first two. Given independent determinant witnesses for the
three matrices, the theorem returns the exact scalar addition
witness. The proof aligns the three factorial enumerations,
uses distributivity on each corresponding entry product, and
combines the even and odd tallies separately.

`list-matrix-leibniz-row-scale` in
`templates/list-matrix-leibniz-row-scale.gelf` proves the
scaling law for any single row over commutative multiplication.
A scalar multiple of the selected row multiplies each term
and each of the two tallies by that scalar. The final
certificate is the exact product of the original determinant
and the scalar. A two-element-field example checks both laws
on the second row, including scaling by zero.

`list-matrix-leibniz-row-replace` in
`templates/list-matrix-leibniz-row-replace-det.gelf` proves
that adding a scalar multiple of another row preserves the
Leibniz determinant. The theorem takes a distinct source
index, a lookup of the source row, and a certified update of
the target row. Its proof copies the source to the target
to obtain a matrix with two equal rows and determinant zero.
The scaling law keeps that term zero, and the row addition
law identifies the original and updated determinants.
A checked two-element-field example adds the first row of the
identity matrix to its second row.

`list-matrix-leibniz-row-swap` in
`templates/list-matrix-leibniz-row-swap-det.gelf` proves
that exchanging two distinct rows negates the determinant.
It returns an exact witness that the original and swapped
determinants add to zero. The swap relation covers any two
valid positions, including nonadjacent positions. Its
factorial rank permutation exchanges the even and odd
tallies. `list-matrix-leibniz-column-swap` proves the
column law by transposing both matrices. A checked
two-element-field example exchanges the first and third
rows of the three-by-three identity.

## Triangular and identity determinants

`list-matrix-leibniz-upper` proves that the general determinant
of an upper triangular square matrix is the product of its
diagonal entries. Its triangular witness records each
diagonal entry and the zeros to its left. The permutation
lemma in `math/vector-permutation-diagonal.elf` shows that a
nonidentity permutation selects a column strictly below the
diagonal. Such a selection makes the whole term zero. The
same file certifies that the identity permutation has
factorial rank zero, so its even term supplies the entire
determinant.

`list-matrix-leibniz-lower` transfers this formula via transpose,
with a certificate that the transpose is upper triangular.
`list-matrix-leibniz-identity` gives exact equality to one for
an identity matrix of any size, including size zero. The
two-element field checks include upper and lower triangular
matrices with off-diagonal entries, and a square identity.

## Multilinear row expansion

`list-matrix-product-row-combinations` in
`templates/list-matrix-row-combination.gelf` turns any rectangular
product witness into a linear combination for each product row.
The left matrix row supplies the coefficients, and the right
matrix supplies the rows in their original order.

`matrix-leibniz-expand-one-row` in
`templates/list-matrix-leibniz-expand-row.gelf` expands a
determinant with one such row in a square matrix. For each
original source row, the resulting certificate holds the
determinant obtained by inserting just that row into the
shared context, its coefficient product, and the exact sum.
The empty combination uses the checked zero-row determinant
law.

`list-matrix-leibniz-product-expansion` checks the full
finite expansion tree for the determinant of a square
product. Each internal node sums the contributions from all
possible choices of the next right-hand row. Its branch
coefficients come from the corresponding left-hand row.
`matrix-leibniz-expansion-follow` locates any bounded
choice vector's determinant leaf, reconstructs the gathered
right-hand rows, and returns the product of the selected
left-hand coefficients. If two different positions choose
the same source row, `matrix-leibniz-expansion-repeat-zero`
proves that leaf is zero by duplicate-row cancellation.
A checked two-element-field example follows the repeated
first-row branch of a two-by-two product.

`list-matrix-leibniz-row-permutation` relates two independent
determinant evaluations when the rows of one matrix are a
certified permutation of the rows of the other. An even
permutation gives exact equality. An odd permutation gives
an exact witness that the two determinants add to zero.
The proof factors the permutation into adjacent swaps and
uses the swap-negation theorem at each step.

`list-matrix-leibniz-product-flat` in
`templates/list-matrix-leibniz-expand-flat.gelf` flattens that
tree into a finite list of weighted contributions, each labelled
by its original row-choice vector. The resulting list sum is
exactly the product determinant. Its proof uses distributivity
to move each coefficient inside a subtree sum and associativity
to join the lists of contributions from successive choices.

The labelled sum has exact path certificates in both directions.
`matrix-leibniz-flat-follow` locates a contribution for any
bounded choice vector and proves that its value is the left-hand
coefficient product times the gathered right-hand determinant.
`matrix-leibniz-flat-sound` recovers the same data from any
member of the flattened list, including the bounds on its choice
vector.

`matrix-leibniz-flat-ordered` proves the flattened list is
strictly ordered by its choice vectors.
`matrix-leibniz-ordered-member-unique` then proves that
each choice occurs at one position, with the same
membership witness for any two derivations of that
occurrence.

`list-matrix-leibniz-factorial-scaled-sum` turns the factorial
tally into a list that weights each entry product by the same
scalar and negates its odd contributions. The exact list sum
is that scalar times the determinant.

`matrix-leibniz-flat-prune-build` removes all choices with
a repeated source index and preserves the exact finite sum.
The decision procedure `vp-choice-view-build` either
certifies a square choice vector as a permutation or finds
two distinct positions selecting the same source. Pruning
preserves all original permutation-labelled members with
their exact weights and preserves their strict label order.

`matrix-leibniz-flat-member-to-factorial` and
`matrix-leibniz-factorial-member-to-flat` match contributions
between the pruned expansion and the scaled factorial list,
preserving both the original permutation label and the exact
weight. The weight agreement uses the inversion sign of the
gathered right-hand determinant and the corresponding
left-hand entry product.

`list-matrix-leibniz-multiplicative` proves that the general
Leibniz determinant of a product of two square matrices is
the product of their determinants over the supplied
commutative ring operations and laws. It accepts an actual
matrix product witness and independently evaluated
determinant witnesses for all three matrices. Its conclusion
is the exact scalar multiplication witness.

The flat expansion and scaled factorial list have unique
labels after repetition terms are removed. The theorem
matches the two lists by exact labelled contributions and
uses finite sum reindexing to equate their totals. Checked
two-element-field examples cover a two-by-two product and
the zero-by-zero case.

## Determinants from row-operation elimination

`templates/list-matrix-leibniz-row-operations.gelf` checks
that adding a scalar multiple of another row, scaling a
row, and swapping distinct rows all preserve rectangular
shape. Each operation carries its determinant factor.
These are one, the scaling scalar, and minus one,
respectively. Scaling by zero is covered as well.

`list-matrix-leibniz-elimination` checks any finite
transcript of these operations. Its accumulated factor
times the independently computed initial determinant equals
the independently computed final determinant.
`list-matrix-leibniz-elimination-upper` gives the product
of the final diagonal when the final matrix has an upper
triangular certificate. If a reciprocal of the accumulated
factor is available, `list-matrix-leibniz-elimination-recover`
relates that reciprocal times the diagonal product to the
original determinant. A checked two-element-field example
swaps two rows, clears a lower entry, and recovers the original
determinant from the final diagonal.

## Field pivot selection and clearing

`matrix-pivot-find` searches any in-bounds column of a
rectangular matrix from top to bottom. It returns a row and
entry lookup with an explicit reciprocal, or a lookup of
zero for every row in the column. Its scalar classifier
requires exact zero or a multiplication witness for the
reciprocal.

`matrix-pivot-clear-tail` uses a selected leading pivot to
clear its column in all subsequent active rows. It preserves
the earlier zero prefixes, extends each cleared row's prefix
through the pivot column, and returns a row-addition transcript
with accumulated factor one.

`list-matrix-triangularize` constructs an upper triangular
form for every square matrix over the supplied field
operations. At a nonzero pivot it performs the selected
swap and clears below. If an active column is zero, it
records the zero-column witness and advances to the next
diagonal position. The result includes the exact row
operation transcript, a reciprocal of its determinant
factor, and a trace of the successful or failed pivot
selection at every position.

`list-matrix-triangularize-det-status` connects the final
diagonal to an independently computed determinant. It
returns exact equality to zero if the triangularizer
records a zero diagonal entry, and an explicit determinant
reciprocal if all diagonal entries are invertible. Checked
examples over the two-element field cover a three-by-three
matrix requiring a pivot swap and a two-by-two matrix that
reaches an all-zero active column.

## Nontrivial kernels of singular matrices

`matrix-null-upper` in `templates/list-matrix-upper-kernel.gelf`
constructs a nonzero kernel vector for an upper triangular field
matrix with a zero diagonal lookup. It sets the coordinate at
the first zero pivot to one and the trailing coordinates to zero,
then solves the earlier rows by back substitution. Its result
contains an exact zero dot product for every row and a reciprocal
witness for one of the vector's coordinates.

`matrix-null-transcript-back` transports those exact zero
dot products backward through row swaps, row additions, and
row scalings in an elimination transcript whose total factor
has a reciprocal. `list-matrix-leibniz-zero-kernel` applies
triangularization and back substitution to any checked zero
Leibniz determinant. It returns the same nontrivial vector
for the original matrix, with its full width and exact row
dot products. The two-element-field instance checks a singular
three-by-three example that needs both a row swap and row
addition and returns the vector `(1, 1, 1)`.

## Triangular systems over fields

`matrix-field-upper-solve` solves a square upper triangular
system with an invertible diagonal for any right-hand side of
the correct length. It returns the solution vector and an exact
dot-product certificate for each row. For a matrix whose Leibniz
determinant has a reciprocal, `list-matrix-field-triangularize-nonsingular`
certifies that elimination produces such an invertible diagonal,
and returns the exact elimination transcript with its factor and
reciprocal.

`list-matrix-field-solve` applies the same elementary operations
to an arbitrary right-hand side, uses triangular back substitution,
and verifies that the resulting vector solves the original system.
The transport certificates cover row swaps, invertible scalings,
and addition of one row's multiple to another.

`list-matrix-field-inverse` uses a single triangularization to
solve all identity columns and assembles them into an exact right
inverse. Transpose invariance of the determinant supplies a right
inverse for the transposed input. Transposing it back gives a left
inverse, and associativity proves the two inverses coincide. An executable two-by-two example over the
two-element field checks the exact inverse and both products after a
leading pivot swap.

`list-matrix-field-solve-matrix` accepts a rectangular right-hand
side of any width. It reuses the same triangularization for each
column and returns an exact matrix product equal to the right-hand
side. The right-inverse construction is its identity-matrix case.
A checked example solves three right-hand sides for a two-row
coefficient matrix.

`list-matrix-field-solve-matrix-unique` and
`list-matrix-field-solve-unique` give exact equality of two matrix
or vector solutions. Their underlying cancellation theorems use only
a left inverse. For vectors, the solutions are required to have the
coefficient matrix's column width. `matrix-field-inverse-unique`
proves equality of any left and right inverses.

`list-matrix-field-inverse-det` proves the converse to the
inverse constructor. The determinant of a right inverse is a
reciprocal of the original determinant. A zero determinant
therefore rules out a right inverse.
`list-matrix-field-invertibility` returns either a nontrivial
kernel vector with determinant zero or a two-sided inverse with
a determinant reciprocal.
