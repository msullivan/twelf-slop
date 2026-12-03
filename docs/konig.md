# Constructive König duality

Load `matching-konig-cover.elf` and `matching-konig-side.elf`
after the matching-to-flow development. A `kc-cover` consists of
the chosen right vertices and the complement of the uncovered
left vertices. The condition `bm-cover` requires every edge from
an uncovered left vertex to end in the chosen right set. Its size
is the sum of the two chosen cardinalities.

The left cost of a source-side mask charges one for every left
vertex outside the side and one for each edge from an inside left
vertex to an outside right vertex. The closed-world total
`kc-cost-cover` selects the outside left vertices and also every
inside left vertex with an edge to the outside right side. It
returns a cover whose chosen-left cardinality is at most the left
cost. `kc-cover-cost` proves the converse construction, using the
uncovered left vertices and chosen right vertices as the internal
source side. That side has left cost exactly the chosen-left size.
[Cover and left-cost proofs](../math/matching-konig-cover.elf)

The closed-world side-map judgments read vertex membership through
the compiled index maps and construct a side from two given masks.
The left and right block readback theorems recover both masks from
that constructed side.
[Side construction and projection](../math/matching-konig-side.elf)

Continue with `matching-konig-cut.elf`. The closed-world total
`kc-compiled-capacity` computes the capacity of the exact compiled
source–sink cut as the left cost plus the number of right vertices
on the source side. The left cost counts source arcs leaving the
side and crossing middle arcs. Each chosen right vertex contributes
its unit arc to the sink.
[Capacity accounting for unit arcs](../math/matching-konig-cut.elf)
