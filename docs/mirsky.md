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
