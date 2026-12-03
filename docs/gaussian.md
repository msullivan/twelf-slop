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
through row choices and certified cancellations. There is no back
substitution or separate theorem about equation-system solutions yet.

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
