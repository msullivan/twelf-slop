# Constructive Mirsky duality

Load `mirsky-chain.elf`, `mirsky-height.elf`, and
`mirsky-height-correct.elf` after the finite Dilworth development.
A chain is a descending list of vertices whose adjacent entries
are related by the strict order. Transitivity makes every later
vertex strictly below every earlier vertex.

The closed-world total `dm-height-of` computes the height of
a vertex. It scans the finite carrier for predecessors and takes
one plus their maximum height, or one if there are none.
Predecessor-count ranks decrease on recursive calls, so the
construction requires no ordering of the carrier labels.
`dm-height-witness` returns a chain attaining the computed height,
and `dm-height-upper` bounds all chains headed by that vertex
by the computed value. `dm-height-strict` shows that heights
strictly increase along a relation edge.
[Chain lists](../math/mirsky-chain.elf) ·
[Height construction](../math/mirsky-height.elf) ·
[Witnesses and bounds](../math/mirsky-height-correct.elf)

Continue with `mirsky-rank-map.elf`, `mirsky-antichain-partition.elf`,
and `mirsky-partition-bound.elf`. The full vertex summary contains
all computed heights and a witness for their maximum. A vertex
of height r receives the zero-based label r minus one.
`dm-rank-color-conflict` proves that a relation edge cannot join
two vertices of the same label, since heights strictly increase
along that edge.

An antichain partition is a surjective finite label map with a
certificate that an edge cannot join two vertices with the same
label. The closed-world total `dm-partition-bounds-chain` proves
that every chain is at most as long as any antichain partition's
number of classes. Following the color map along a chain yields an
injective finite map. If the chain length equals the full label
range, that injection is onto, so `dm-full-chain-partition` proves
that every label is used in the original coloring.
[Rank coloring](../math/mirsky-rank-map.elf) ·
[Antichain-label certificates](../math/mirsky-antichain-partition.elf) ·
[Bounds and nonempty classes](../math/mirsky-partition-bound.elf)

## Constructive Mirsky theorem

Load `mirsky.elf` last. The closed-world total `dm-solve` takes a
finite Boolean strict-relation matrix with supplied irreflexivity
and transitivity witnesses. It returns a concrete longest chain
and an antichain partition with exactly as many nonempty classes
as there are vertices in that chain.

The closed-world total `dm-solved-witnesses` exposes the chain's
vertex list and the partition's onto label map. The minimum
partition theorem `dm-solved-minimum` bounds the number of
competing antichain classes below by the common size, and
`dm-solved-longest` bounds every competing chain above by it.
The queries cover the empty order, the three-vertex fork, and a
two-vertex chain whose carrier numbering reverses its order.
[Solver and optimality proofs](../math/mirsky.elf)
