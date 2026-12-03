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

## Minimum cover and maximum matching

Load `matching-konig.elf` last. The result applies to the finite
bipartite graphs represented by Boolean adjacency rows and the
compiled directed network in which every capacity is one.

- `kc-cover-cut` constructs a source–sink cut of exactly the size of
  any supplied cover. `kc-cut-cover` constructs a cover of at most
  the capacity of any supplied source–sink cut.
- `kc-solve` uses the checked integral flow solver to construct a
  partial matching and a vertex cover of the same size.
  `kc-solved-minimum` bounds that size above by every competing
  cover's size. `kc-solved-maximum` bounds that size below by every
  competing matching's size.
- `kc-solved-equality` identifies the constructed cover's size with
  the cardinality returned by the independent maximum matching
  solver.

All of these are closed-world total judgments. Queries cover two
left vertices competing for one right endpoint, the empty graph,
and a cut that crosses a middle arc. In the crossing case the left
endpoint enters the cover even though it is on the source side.
[Duality proofs and examples](../math/matching-konig.elf)

The finite-order development uses these equal-size matching and
cover certificates to construct an antichain and a chain
partition of equal size.
[Constructive Dilworth theorem](dilworth.md)
