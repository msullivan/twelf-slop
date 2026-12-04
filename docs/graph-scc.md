# Strongly connected components

`scc-component-blocks` takes a finite directed edge list and optional
additional vertex labels. It computes a partition of the edge endpoints
and additional vertices into strongly connected components, the
condensation edges, and a topological order of the components. The
output includes a duplicate-free vertex list for each component in that
order. Supplying an isolated vertex includes its singleton component.

## Component labels and blocks

A vertex's label is the first vertex in the enumeration that can reach
it and can be reached from it. The enumeration lists both endpoints of
every edge, followed by the supplied vertices. Repeated occurrences
remain in this enumeration. The component label depends on this order.

`scc-label-sound` constructs paths in both directions from equal
component labels. `scc-label-complete` proves that any two vertices with
paths in both directions have equal labels. Its proof examines the first
choice at which two searches could differ. If one accepts a
representative and the other skips it, concatenating paths would refute
the skipped comparison's negative search certificate.

`scc-block-build` filters the vertex assignment by a label and removes
duplicate vertices. `scc-block-sound` and `scc-block-complete` certify
that each resulting block contains exactly the enumerated vertices with
its label. The ordered collection of labels has the same membership as
the labels produced by the vertex assignment. `scc-block-partition-nonempty`, `scc-block-partition-cover`, and
`scc-block-partition-disjoint` respectively give a vertex for every emitted
block, a block for every enumerated vertex, and equality of labels when
two blocks share a vertex.

## Condensation and order

`scc-condensation-project` proves that each original edge either stays
inside one component or appears between the corresponding labels.
`scc-condensation-origin` certifies the original edge for each
condensation edge. Multiple original edges can project to the same pair,
so the condensation edge list can contain parallel occurrences.

`scc-path-lift` replaces each condensation edge by an original path
between its component labels. `scc-acyclic` uses that lifting to refute
a positive closed walk. Applied to its last edge, the preceding path
would give return reachability and would make the two endpoint labels
equal, contradicting the certificate for a crossing edge.
`scc-condensation-sort` uses the certified topological sort to list all
and only the component labels, including isolated components.

## Verification and load order

Load the graph path, frontier reachability, and topological sorting
developments in [graphs.md](graphs.md), ending with
`math/topological-sort.elf`. Then load:

1. [Mutual reachability](../math/graph-scc-reach.elf)
2. [Canonical labeling](../math/graph-scc-partition.elf)
3. [Condensation edges](../math/graph-scc-condensation.elf)
4. [Acyclicity](../math/graph-scc-acyclic.elf)
5. [Topological order](../math/graph-scc-order.elf)
6. [Explicit component blocks](../math/graph-scc-blocks.elf)
7. [Executable example](../math/graph-scc-examples.elf)

The checked example uses edges (0 \to 1), (1 \to 0), and (1 \to 2)
and includes the isolated vertex (3). The only condensation edge is
from the component labeled (0) to the component labeled (2). The
query checks the full block list in order, including ({3}),
({0,1}), and ({2}). Universal theorems use `%total` in the empty
LF context. The implementation uses repeated certified graph searches.
