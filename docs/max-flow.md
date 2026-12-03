# Integral flows and residual cuts

The network is a finite list of directed arcs with natural-number
capacities. Vertex indices are bounded by the network's arity. The
first vertex is the source, and the second is the sink. Arc positions
distinguish parallel arcs, and self-loops are allowed. An `mf-flow`
assigns one amount to each arc and carries its capacity bound.
`mf-feasible` checks conservation by tallying each vertex's outgoing
and incoming flow. The source's net outflow and the sink's net inflow
both equal the declared value. [Network and feasibility signatures](../math/max-flow.elf)

A cut labels each vertex by its side. A source-sink cut includes the
source and excludes the sink. Its capacity sums the capacities of arcs
leaving the source side. The proof of weak duality splits the outgoing
and incoming totals for that side into internal and crossing amounts.
Conservation reduces the difference to the source value. Internal
amounts cancel, and each outward flow is bounded by its capacity.
[Weak duality proof](../math/max-flow-duality.elf)

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `mf-cut-capacity` | Side vector, network | Cut capacity |
| `mf-feasible-account` | Feasible flow, source-sink cut capacity derivation | Crossing flow amounts, net crossing balance, bound on outgoing flow |
| `mf-weak-duality` | Feasible flow, source-sink cut capacity derivation | Proof that the flow value is at most the cut capacity |

A cut is residual-closed when all arcs crossing out of its source side
are saturated and arcs crossing in carry zero flow. The crossing
identity gives equality of the flow value and cut capacity. The
resulting `mf-optimal` certificate carries both feasibility and the
matching capacity. Its maximum-flow and minimum-cut consequences
follow from weak duality. [Residual optimality proof](../math/max-flow-residual.elf)

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `mf-residual-optimal` | Feasible flow, source-sink cut capacity derivation, residual closure | Matching max-flow and min-cut certificate |
| `mf-optimal-max` | Certificate, any competing feasible flow | Bound on the competing value |
| `mf-optimal-min` | Certificate, any competing source-sink cut | Lower bound on the competing cut capacity |

Residual search builds forward edges wherever flow is strictly below
capacity and reverse edges wherever it is positive. Tabulated
breadth-first search decides reachability with the residual edge
count as its bound. If the sink is unreachable, the search classifies
each vertex by its reachability from the source. A residual edge
leaving the reachable side would extend its source path to its
unreachable endpoint, so the resulting cut is closed.
[Certified residual search](../math/max-flow-search.elf)

| Closed-world total judgment | Inputs | Outputs |
| --- | --- | --- |
| `mf-residual-build` | Capacity-bounded flow assignment | Exact residual edge list and construction derivation |
| `mf-closed-if-unreachable` | Residual construction and sink unreachability proof | Reachable side and residual closure |
| `mf-residual-search` | Feasible flow | Shortest residual source-to-sink path or matching max-flow/min-cut certificate |

The query starts with a zero flow on a three-vertex network and finds
a two-edge residual path. A second query starts with two units on
that path and certifies optimality through the reachable cut.
The search operates on a supplied feasible flow. Augmenting a flow
along a residual path and iterating to a maximum remain open here.

Load `max-flow.elf`, `max-flow-duality.elf`,
`max-flow-residual.elf`, and `max-flow-search.elf` in that order
after `partial-recursive.elf` for finite indices, `build/collections.elf`
for vectors, `finite-set.elf` for membership bits, `euclid.elf` for
arithmetic, and `graph-frontier.elf` and its graph prerequisites.
