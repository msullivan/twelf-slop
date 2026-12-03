# Finite Ramsey theorem for two colors on pairs

A triangular table supplies one color for each unordered pair of
distinct vertices. We use the table type shared by the Erdős–Szekeres
development. The two direction constructors serve as color names.
No transitivity assumption is required.

`ra-induced-build` restricts a coloring to a bit mask, and
`ra-edge-lift` proves its edges retain their ambient colors.
A homogeneous subset is an explicit list of finite vertex indices
with a same-color edge between each earlier and later position.
`ra-clique-pair` reads that edge from two list lookups.
`ra-clique-lift` transports this witness out of an induced subset.
[Induced colorings](../math/finite-ramsey-subsets.elf) ·
[Homogeneous subsets](../math/finite-ramsey-homogeneous.elf)

The checked recurrence is `R(0,b) = R(a,0) = 0`, `R(1,b) = R(a,1) = 1`
for positive `a` and `b`, and `R(a,b) = R(a−1,b) + R(a,b−1)` when both
are at least two. `ra-bound-build` computes this sufficient size.
The proof removes one vertex, divides the remainder by the
colors of its incident edges, and checks that one class meets its
smaller bound. It recurses on that induced coloring. A witness in
the chosen color grows by adding the removed vertex. A witness
in the other color lifts unchanged in size.

`ra-solve` takes the coloring, the computed bound, and a proof
that the number of vertices meets it. It returns a homogeneous
subset of exactly the corresponding target size. The examples
check the triangle bound of six, recover vertices 0, 1, 2 in
the all-red coloring, and recover the blue triangle on vertices
0, 2, 4 of a red six-cycle with blue chords.

Load the four signatures in the order `finite-ramsey-subsets.elf`,
`finite-ramsey-homogeneous.elf`, `finite-ramsey-bound.elf`,
`finite-ramsey.elf` after the triangular coloring interface.
[Recursive bound](../math/finite-ramsey-bound.elf) ·
[Ramsey solver and examples](../math/finite-ramsey.elf)

## The exact triangle Ramsey number

`finite-ramsey-triangles.elf` checks an obstruction certificate for
two-colorings. At each successive vertex, its later red neighbors
have only blue edges between them, and its later blue neighbors
have only red edges between them. A proposed monochromatic triangle
contradicts the certificate at its earliest vertex.

`finite-ramsey-three.elf` supplies that certificate for a red
five-cycle and its blue complement. `ra-five-no-red` and
`ra-five-no-blue` rule out either triangle. For each size at most
five, `ra-smaller-coloring` constructs an induced counterexample
and `ra-smaller-no-triangle` rules out a triangle in it.
`ra-six-triangle` constructs one of the two triangles in every
six-vertex coloring. These witnesses give (R(3,3)=6).

Load the two files after `finite-ramsey.elf`.
[Triangle obstruction certificates](../math/finite-ramsey-triangles.elf) ·
[Sharp five-cycle bound](../math/finite-ramsey-three.elf)

## Cliques and independent sets in finite graphs

`gr-ramsey` accepts a square `bm-graph` with a proof that its
vertex count meets the same recursive bound. It returns an ambient
`bm-mask` selecting either a clique of size A or an independent
set of size B. Its image certificate relates the mask to the actual
vertices selected by the Ramsey solver.

An unordered pair is adjacent if the matrix contains an edge in
either orientation. Every selected pair can be queried with
`gr-selected-pair`. In the clique case the result contains an
original matrix edge; in the independent case it contains proofs
of absence in both orientations. For a symmetric matrix,
`gr-symmetric-edge` gives both original edge orientations.
These pair judgments apply to distinct ambient vertices.

The examples check a two-element clique witnessed by its reverse
arc and retrieve the nonconsecutive independent vertices 0, 2, 4
of a six-cycle, including the nonedge evidence for 0 and 2.
Load the two signatures after the finite Ramsey theorem.
[Graph coloring interface](../math/finite-ramsey-graph-coloring.elf) ·
[Ambient clique and independent set](../math/finite-ramsey-graph.elf)
