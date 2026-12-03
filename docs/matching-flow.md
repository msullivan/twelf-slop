# Bipartite matching by integral unit flow

Load `matching-flow-selection.elf` and `matching-flow-loads.elf`
after the matching, finite-map, and max-flow signatures. The
middle-layer model assigns zero or one unit to each present
adjacency entry. Absent entries cannot carry flow. Each left row
sends zero or one unit in total. The model records the number of
selected edges and all right-side loads.
[Middle-layer selections](../math/matching-flow-selection.elf)

The closed-world total `bf-selection-matching` takes such a
selection and a proof that all right loads are at most one.
It returns an existing `bm-best` partial matching of exactly
the selected size. The closed-world total `bf-matching-selection`
takes a partial matching and a right-sized zero vector and
returns a unit selection of the same size with right loads
at most one. The proofs identify right loads with fiber counts
of the finite edge map, so an overfull right vertex corresponds
to two distinct left positions selecting it.
[Load and matching equivalence](../math/matching-flow-loads.elf)

Load `matching-flow-network.elf` and `matching-flow-assignments.elf`
next. The network construction puts the source and sink first,
then disjoint consecutive blocks for the left and right vertices.
It emits a unit arc from the source to each left vertex, a unit arc
for each present adjacency entry, and a unit arc from each right
vertex to the sink. Both directions of the assignment encoding
are total. They expose the source and middle arc bits and the
binary right-to-sink amount vector of a capacity-valid assignment.
The encoding itself imposes only arc capacities.
[Compiled network](../math/matching-flow-network.elf) ·
[Capacity-valid assignments](../math/matching-flow-assignments.elf)

The next two signatures are `matching-flow-scatter.elf` and
`matching-flow-ledger.elf`. Scattering assigns a vector of amounts
to indexed coordinates by credits. The checked row tally connects
the middle-arc bits in a compiled row to its general max-flow tally,
preserving the source and sink coordinates. The source ledger
records each row's incoming source bit and outgoing middle count
and accumulates the right loads. Its left-balance condition is
equivalent to a middle-layer selection. The sum of that selection's
right loads equals its cardinality.
[Row tally](../math/matching-flow-scatter.elf) ·
[Source ledger](../math/matching-flow-ledger.elf)
