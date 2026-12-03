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

Load `matching-flow-tallies.elf`, `matching-flow-layout.elf`, and
`matching-flow-reduction.elf` next. The total tally theorem computes
the source and sink totals and separates the internal vertices
into their left and right blocks. Uniqueness of general flow
tallies makes those computed blocks agree with any supplied
feasibility derivation.
[Compiled tallies](../math/matching-flow-tallies.elf) ·
[Canonical vertex blocks](../math/matching-flow-layout.elf)

The closed-world total `bf-network-extract` takes a compiled
network and a feasible integral flow. It returns a middle-layer
selection whose size equals the flow value and whose right loads
are binary. The closed-world total `bf-network-embed` constructs a
feasible integral flow of the same value from a matching selection
with binary loads. In one direction conservation equates both
blocks. In the other direction the matching selection supplies
that equality and the matching source and sink totals.
[Flow conservation in both directions](../math/matching-flow-reduction.elf)

## Maximum cardinality

Load `matching-flow-maximum.elf` last. The closed-world total
`bf-solve` compiles the graph, runs the existing integral
`mf-solve` algorithm, and returns the matching extracted from
that flow with the matching max-flow/min-cut certificate.
`bf-solved-maximal` bounds the size of every competing partial
matching by the result. `bf-maximum-value` proves equality of this
flow value with the cardinality certified by the separate
`bm-maximum` matching computation. It does so by embedding that
matching and extracting a match from the certified flow, giving the
two opposing inequalities.

The queries check that two left vertices competing for one right
neighbor yield one matching edge and that the empty graph yields
the empty matching.
[Solver, optimality, and queries](../math/matching-flow-maximum.elf)

The companion König development converts vertex covers to equal-capacity
cuts and arbitrary cuts to covers bounded by their capacity. It uses
the same unit-capacity network to construct a minimum cover and a
maximum matching of equal size.
[Constructive König duality](konig.md)
