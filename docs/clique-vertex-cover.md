# Clique, independent set, and vertex cover

The development uses triangular adjacency tables for finite simple graphs.
Each unordered pair of distinct vertices has one entry. An ordered vertex
list is a clique if every pair has color `up`, and an independent set if
every pair has color `down`.

[clique-complement.elf](../math/clique-complement.elf) constructs the graph
complement by changing every pair's color. The vertex indices and lengths
stay fixed. The checked forward and backward implications use the same
ordered list, so a clique of size (k) corresponds to an independent set
of size (k) in the complementary graph.

[clique-selection-complement.elf](../math/clique-selection-complement.elf)
flips each bit of a selected vertex mask. Its cardinality theorem returns
(k+ell=n), where (k) is the number of selected vertices, (ell) is
the number in the opposite mask, and (n) is the ambient size. Its
membership theorems give a constructive classification into exactly one
of the two masks.

[clique-cover.elf](../math/clique-cover.elf) checks that complementing an
independent mask gives a vertex cover, and that complementing a vertex
cover gives an independent mask of the same graph. The endpoint theorems
recover a marked endpoint from any edge of a covered graph, and a
nonedge from any ordered pair of marked vertices of an independent mask.
[clique-independent.elf](../math/clique-independent.elf) converts between
independent masks and their ordered lists of vertices.
[clique-cover-reduction.elf](../math/clique-cover-reduction.elf) combines the
conversions for exact clique size (k) and exact cover size (n-k).

[sat-vertex-cover.elf](../logic/sat-vertex-cover.elf) composes these results
with the [SAT-to-clique reduction](sat-clique.md). The ordinary output is the
complement of the occurrence graph, with target size equal to the number
of literal occurrences minus the number of clauses. If the number of
clauses is greater than the number of occurrences, a clique of the
requested size is impossible. The reduction returns a fixed graph with
one edge and a cover target of zero in this case. The checked theorems
translate witnesses in both directions for all finite CNFs.

The output graph is a finite adjacency table and the witnesses are
inductive masks and lists. Native bit-level serialization and machine
running time remain separate proof obligations.
