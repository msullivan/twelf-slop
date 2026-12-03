# Vertex cover reduces to Boolean set cover

Given a finite simple graph, the reduction makes one universe element
for each edge present in its triangular adjacency table. It makes one
candidate set per vertex. The set of a vertex contains exactly the edges
incident to that vertex. The target number of selected sets is the target
number of selected vertices.

The Boolean incidence matrix has one row per universe element and one
column per candidate set. Its edge row contains the union of the two
singleton endpoint sets. The same cardinality-indexed vertex mask is
used as the set selection throughout the witness conversions.

| Theorem | Checked claim |
| --- | --- |
| `vsc-reduction-build` | Compute the incidence matrix from the finite graph. |
| `vsc-reduction-forward` | A vertex cover yields a Boolean set cover on the exact same mask. |
| `vsc-reduction-back` | A Boolean set cover yields a vertex cover on the exact same mask. |
| `vsc-reduction-edge-count` | The matrix row count equals the exact number of present edges in the triangular table. |
| `vsc-reduction-size` | A graph with (n) vertices and (e) edges yields exactly (en) matrix cells, with (ele n(n-1)/2). |

The public theorems and two concrete checker queries are in
[vertex-set-cover.elf](../math/vertex-set-cover.elf). The universe
enumeration maps any position to an actual graph edge and locates a
position for any actual edge. The two correspondence proofs are in
[vertex-set-cover-edge-index.elf](../math/vertex-set-cover-edge-index.elf).
The incidence-row lemmas translate in both directions between a selected
endpoint and a selected column whose incidence bit is on. See
[vertex-set-cover-incidence.elf](../math/vertex-set-cover-incidence.elf).

The checked size counts Boolean cells of the finite rectangular matrix.
Packed encoding and native machine running time remain open.
