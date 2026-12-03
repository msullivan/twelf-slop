# Gaussian forward elimination

[The Gaussian template](../templates/gaussian.gelf) operates on rectangular
matrices indexed by both row count and column count. It uses the coefficient
vectors and scaled subtraction certificate from the
[polynomial template](polynomials.md). A field instance supplies a decidable
zero test and division by a nonzero coefficient.

In the first column the algorithm finds the first nonzero entry. If the whole
column is zero, it records evidence that each leading entry is zero, then
drops the column. If it finds a pivot, it moves the pivot row ahead of the
other rows and subtracts the appropriate multiple from each of them.
The original order of the other rows is preserved. Each subtraction records
the multiplier, cancellation of the leading entry, and a proof of the
coefficient equations that reconstruct the original row. The algorithm
then recurses on a matrix with one fewer column.

Twelf checks totality on every rectangular matrix, including matrices with
no rows or no columns. The result type certifies the echelon shape: a pivot
row has a nonzero leading entry and appears above rows whose active portion
starts in a later column. A transcript connects the input to that result
through row choices and certified cancellations. The forward phase does not perform back substitution.

[The checked two-element field instance](../instances/polynomials.elf.in)
includes a rank-two example where the first pivot is in the second row.
Load its generated signature after `math/nat.elf` and
`build/algebra.elf`.

The [rational field instance](../instances/polynomials-rational.elf.in)
uses the same template with equality by cross multiplication. It includes
a query for rows `[2, 1]` and `[1, 1]`, where subtracting half the pivot
row leaves the second pivot `1/2`. Load the generated signature after
`math/rat-laws-distribute.elf` and `build/rational-field.elf` along
with their dependencies.

## Solution equivalence over the two-element field

[The solution proof](../math/gaussian-f2.elf) interprets each row as a
homogeneous equation whose left side is a dot product with the proposed
solution vector. It derives the linearity needed for a row update:
if the old row is the residual row plus a scalar multiple of the pivot
row, its dot product is the residual dot product plus the same scalar
multiple of the pivot dot product. This is proved by induction over the
coefficient vectors using the checked field laws. Consequently, for a
vector satisfying the pivot equation, the old and residual row equations
are equivalent. A similar argument for removing an all-zero column
shows why each implicit zero in the staircase is sound.

Twelf checks that `bit-gauss-preserves-solutions` turns a solution of the
input matrix into a solution of the resulting echelon system and that
`bit-gauss-reflects-solutions` recovers the original solution. The proofs
handle arbitrary input matrices, solution vectors, and reduction
transcripts over the two-element field. Load the proof after
`build/polynomials.elf`.

## Generic solution equivalence

[The symbolic solution template](../templates/gaussian-symbolic.gelf)
establishes solution equivalence over a field with the supplied coefficient
equality. A dot product is a symbolic sum of coefficient products, and a
row is satisfied when its dot product has a commutative-ring equation
to zero. This permits intermediate fraction representatives to differ.

Twelf checks that coefficientwise linear combinations commute with the
dot product. The pivot equation then makes the eliminated component vanish
for each proposed solution. The proof of the reverse direction puts the
original row back using the same combination. The checked theorems
`gauss-*-symbolic-preserves-solutions` and
`gauss-*-symbolic-reflects-solutions` lift these facts to every reduction
transcript. Both field instances include these theorems. Since they hold
for each vector, they also apply when one fixes the last coordinate for an
augmented system.

## Back substitution

[The solver template](../templates/gaussian-solve.gelf) computes a solution
for each homogeneous system and choice of free coordinates. It works
backwards through the echelon form. In a free column it keeps the supplied
coordinate, and at a pivot it evaluates the dot product of the already
solved suffix and solves the remaining scalar equation by dividing by
the nonzero pivot. The output certifies that the chosen free coordinates
were preserved and that the solution satisfies all original rows.
Twelf checks totality and both certificates.

The rational instance solves `2x + y = 0` with the supplied free value
`y = 1` and checks that it obtains `x = −1/2`. The solver takes homogeneous
systems; its witness is a solution, together with the requested free
values, rather than an inconsistency certificate for an augmented system.
