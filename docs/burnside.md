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

## Computing the orbit partition

[Orbit enumeration](../templates/action-orbit-classes.gelf)
computes the distinct points reachable from any point by scanning the
group's finite enumeration. The orbit certificate records an action
reaching each included point and a recorded image for every group
element. Multiplication and inversion verify transitivity and
symmetry of reachability, and the identity verifies reflexivity.

[Variable-size class partitioning](../templates/finite-variable-classes.gelf)
uses the finite stable cut to remove these complete orbits. Its
remaining-list invariant shows that whenever a representative
remains, all points equivalent to that representative remain. The
certificate records complete orbit containment and equality between
the selected length and the whole orbit length at each step. The
result covers the point enumeration with one step per orbit and
allows different orbit sizes. The example computes one orbit for
the parity action of the cyclic group of order four.

The generated signature now also depends on
`action-orbit-classes.gelf` and `finite-variable-classes.gelf`.

## Burnside count

[The Burnside theorem](../templates/burnside.gelf) combines the
computed fixed-point incidences with the complete orbit
partition. At each orbit it takes two numerical certificates:
the column counts are all the stated stabilizer order, and that
order times the whole orbit length is the group order. The
certificate uses the very same cut to partition both the points
and their column counts. It checks the contribution of each orbit,
then transfers the resulting total to the sum of the row counts.
The conclusion is
`orbit count × group order = Σ_g |Fix(g)|`, with a companion
divisibility witness.

For the cyclic group action, the checked instance computes the
single orbit, reads the two actual matrix column counts, and gets
its local product witness from the checked orbit–stabilizer
theorem. The Burnside query checks that the four fixed pairs give
an average of one. This template takes the local numerical
certificates as inputs.

Add `templates/burnside.gelf` to the prerequisites of
`build/finite-lagrange.elf`.

## Computing the numerical certificates

[Runtime action fibers](../templates/action-runtime-fiber.gelf)
enumerate all elements with a specified image. For a fixed base
point, their lengths are the multiplicities of the image labels.
[Fiber bijections](../templates/action-fiber-bijection.gelf) prove
that every nonempty image fiber has the stabilizer's cardinality:
left translation is the forward direction, and multiplying by
the inverse representative computes a stabilizer preimage.

[The runtime orbit–stabilizer proof](../templates/action-orbit-cardinality.gelf)
forms a second incidence matrix. Its rows are group-element image
labels and its columns are the distinct orbit points. Each row has
exactly one on entry, and every column counts a fiber of stabilizer
size. The double count proves the orbit–stabilizer product for any
runtime base point. The output includes an actual fixed-element
column certifying the stabilizer count. The second point in the
cyclic group example also checks this runtime theorem.

[The full Burnside theorem](../templates/action-burnside.gelf)
constructs all numerical orbit weights from the action alone.
A reachable point has the same complete orbit list with its base
changed. Thus its orbit–stabilizer product has the same positive
orbit-size factor as the representative's product. Cancellation
gives equal stabilizer counts. Position-aligned count inclusions
carry these equalities through the successive orbit cuts. The
theorem computes the fixed-point totals and orbit partition and
returns their equality as a multiplication witness. No local
orbit-weight certificates are inputs to this final theorem. In the
example, it computes total four and one orbit.

Load `math/finite-incidence-match.elf` and
`math/finite-count-inclusion.elf` after the incidence lookup and
weighted partition files. The generated signature also requires
`action-runtime-fiber.gelf`, `action-fiber-bijection.gelf`,
`action-orbit-cardinality.gelf`, and `action-burnside.gelf`.

A second action example adds one fixed point to the parity action,
so its orbit lengths are two and one and its stabilizer orders
are two and four. The automatic theorem computes total eight and
two orbits.
