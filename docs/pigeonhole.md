# Finite pigeonhole, injections, and surjections

A map from a set of size (M) to a set of size (N) is a vector
of (M) finite indices, each bounded by (N). The theorem
`ph-pigeonhole` takes such a map and evidence that (M>N).
It returns two distinct domain indices and lookup derivations
showing that both map to the same codomain index.

The proof considers the image of the first position. If that image
occurs in the tail, the first position and the tail occurrence give
the collision. Otherwise the tail avoids that codomain index.
Removing it from the codomain and reindexing the tail reduces both
sizes by one. A collision in the smaller map lifts to the original.
[Collision theorem and checked example](../math/pigeonhole.elf)

The injection decision returns either an injection certificate or a
collision. A finite injection forces (M\le N), and the converse
constructs the prefix inclusion. At equal sizes an injection maps
some input to every requested codomain index.
[Injections](../math/pigeonhole-injections.elf)

The surjection decision returns a right inverse or a codomain index
with a proof that the map misses it. A finite surjection forces
(N\le M). At equal sizes the right inverse is injective and hence
surjective, which yields injectivity of the original map.
[Surjections](../math/pigeonhole-surjections.elf)

The [Erdős–Szekeres proof](erdos-szekeres.md) uses the collision
theorem on finite pairs of natural-number ranks.
