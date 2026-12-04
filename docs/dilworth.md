# Finite antichains and chain partitions

Load `dilworth-antichain.elf` and `dilworth-chain-base.elf` after
the matching-to-flow and König developments. A square Boolean
graph represents the strict relation on its common finite
vertex set. A `dw-antichain` is a mask whose selected vertices
have no relation edge between them.

The closed-world total `dw-konig-antichain` uses the vertex cover
paired with a maximum matching by `kc-solved`. It selects vertices
chosen by neither side of the cover. If an ordered edge joined two
of them, its left endpoint would be uncovered and its right
endpoint would not cover it. The selected set's size plus the
matching size is at least the carrier size.
[Antichains from covers](../math/dilworth-antichain.elf)

A `dw-chain-map` assigns a chain label to every vertex, uses every
label, and certifies that distinct vertices sharing a label are
comparable. `dw-chain-antichain-bound` proves that any given
antichain has size at most the number of labels in any such
partition. It restricts the label assignment to the antichain
and refutes collisions between distinct vertices. The closed-world
total `dw-tight-antichain` constructs an equal-sized antichain
when supplied a chain partition whose size plus the maximum matching
size is exactly the carrier size. The matching-path construction
below supplies that partition.
[Chain-map bound and conditional equality](../math/dilworth-chain-map.elf)

Load `dilworth-order.elf` and `dilworth-rank.elf` after the
antichain and chain-map signatures. A finite strict partial order
is a square Boolean matrix with certificates of irreflexivity
and transitivity. Membership in the relation is decidable by
`dw-edge-decide`. The transitivity table supplies row inclusion
for every edge, which gives the total edge-composition theorem.

The closed-world total `dw-rank-increase` proves that the number
of predecessors strictly increases along each order edge. Column
membership describes predecessor sets. Transitivity embeds the
source's column in the target's, and the source vertex itself is
in the target's column while irreflexivity excludes it from its
own column. This rank gives a well-founded measure for following
matching predecessors without assuming a topological numbering
of the carrier.
[Strict partial orders](../math/dilworth-order.elf) ·
[Predecessor ranks](../math/dilworth-rank.elf)

Load `dilworth-image.elf`, `dilworth-links.elf`,
`dilworth-roots.elf`, `dilworth-paths.elf`,
`dilworth-partition.elf`, then `dilworth-chain-map.elf`.
An injection of M selected left vertices has an exact image mask
of size M. The complement lists the matching starts, which have
no incoming matching link. The closed-world total `dw-root-build`
follows predecessors to a start and returns a concrete path to the
original vertex. Each step lowers the predecessor-count rank.

The closed-world total `dw-root-partition-build` labels every vertex
by its start and certifies that every label is used. If the number
of labels is K on N vertices, it returns a proof of K + M = N.
Members of the same chain have paths from the same start. Matching
successors are unique, so one endpoint lies on a path to the other.
Transitivity gives their order comparison. This yields a labeled
partition into K nonempty chains, with the matching paths available
as witnesses.
[Image and starts](../math/dilworth-image.elf) ·
[Matching links](../math/dilworth-links.elf) ·
[Root paths](../math/dilworth-roots.elf) ·
[Order comparisons](../math/dilworth-paths.elf) ·
[Partition construction](../math/dilworth-partition.elf)

## Constructive Dilworth theorem

Load `dilworth.elf` last. `dw-solve` takes the finite Boolean
matrix and its supplied transitivity and irreflexivity certificates.
It returns a chain partition and an antichain of the same size,
along with the König solution and the equation relating the size
to the matching cardinality. The construction works with any
numbering of the finite carrier. The strict matrix encodes the
partial order by omitting equality.

The closed-world total `dw-solved-witnesses` exposes both
certificates. `dw-solved-antichain-maximum` bounds every competing
antichain by the common size, and `dw-solved-chain-minimum` bounds
every competing chain partition below by it. Chain partitions
are represented by a surjective finite label map and comparable
fibers. The constructive label map carries concrete paths to
its matching starts.

The queries check the empty poset, a two-element chain of width
one, and a fork of width two.
[Solver, optimality, and examples](../math/dilworth.elf)

The dual finite-order theorem constructs a longest chain and a
minimum antichain partition of equal size using longest-chain
heights.
[Constructive Mirsky theorem](mirsky.md)
