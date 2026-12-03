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
