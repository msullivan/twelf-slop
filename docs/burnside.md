# Fixed-point counts and Burnside's lemma

[Finite incidence matrices](../math/finite-incidence.elf) are rectangular
matrices of off/on entries with both dimensions in the type. The
[double-count theorem](../math/finite-incidence-double.elf) proves that
summing the row counts and summing the column counts give equal
totals. It adds one row at a time and proves that the sum of the
column counts increases by that row's number of on entries. A
rectangular two-by-three query checks both totals.

The [action incidence template](../templates/action-incidence.gelf)
computes the matrix of fixed pairs for a given finite action. Each
on cell carries an action witness of `g·x=x`. Each off cell carries
an image and its distinctness from `x`. Row counts count the points
fixed by each group element. Column counts count the group elements
fixing each point. [Indexed lookup](../math/finite-incidence-index.elf)
ties these statements to the same occurrences used by the sum.

[Weighted finite partitions](../math/finite-weight-partition.elf)
apply the same stable cut to both element and count lists. If each
selected block has constant weight and its length times that weight
is `G`, then the total weight is the number of blocks times `G`.
The coupling of cuts ensures that counts remain with their elements.

The cyclic group of order four acting on two points by parity has
four fixed pairs. Its checked incidence query computes both totals
and extracts the count of two group elements fixing point zero.

Load the incidence matrix, double-count theorem, weighted partition,
and incidence lookup after `math/finite-partition.elf`. Generate
`build/finite-lagrange.elf` with `templates/action-incidence.gelf`
added to its prerequisites, and load the generated signature after
these files.
