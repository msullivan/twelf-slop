# Finite bipartite matching

[The graph signature](../math/matching.elf) represents each adjacency row
by a Boolean mask indexed by its width and the number of selected
positions. The graph carries the size of both vertex sets. A full left
matching consists of an injective map from left vertices to right vertices
and evidence that every selected pair is an edge.

[Hall necessity](../math/matching-hall.elf) gives a cardinality bound for
every left subset and every right set containing its neighbors. The proof
restricts the original matching to the left subset, then reindexes its
values in the covering right set. A collision in that smaller map would
lift to two distinct left vertices mapped to the same original right
vertex, contradicting injectivity. Applying the injective map cardinality
bound gives (|S| le |T|).

[The neighborhood algorithm](../math/matching-neighbors.elf) unions the
adjacency rows selected by a left mask. Twelf checks that the computed mask
covers those rows and is contained in every covering mask. The total
theorem `bm-hall-neighbors` therefore gives (|S| le |N(S)|) for every
full matching and left subset. A checked query selects the first and last
vertices of a three-by-three graph and constructs the bound for their
two-element neighborhood.

Load `matching.elf`, `matching-hall.elf`, and
`matching-neighbors.elf` after `pigeonhole-injections.elf` and its
prerequisites.

## Complete decision procedure

[Map enumeration](../math/matching-enumerate.elf) constructs the finite
list of all maps of the specified dimensions. The total theorem
`bm-all-maps-complete` constructs an occurrence in that list for every
well-typed map. The [decision procedure](../math/matching-decide.elf)
scans the list, first checking that a map chooses edges and then testing
injectivity. A positive decision carries the matching. A negative
decision carries one missing-edge or collision certificate for every
candidate. The theorem `bm-matching-refute` locates a purported matching
in the enumeration and derives a contradiction from its rejection.

Queries check the successful three-by-three graph, two left vertices
competing for one right vertex, and the boundary cases of empty left
and right sides. Load `matching-enumerate.elf` and
`matching-decide.elf` after the three earlier files.

This is exhaustive search over (R^L) maps for (L) left and (R) right
vertices. A polynomial-time augmenting-path implementation and the
sufficiency direction of Hall's theorem are separate proof targets.

## Maximum cardinality

[The subset development](../math/matching-subsets.elf) enumerates every
left mask and selects the induced rows while retaining all right
vertices. A full matching of such a subgraph represents a partial
matching of the original graph. [The maximum solver](../math/matching-maximum.elf)
uses the complete decision procedure on each subset and keeps the
largest feasible size. The empty subset gives an initial matching
for every graph.

The total theorem `bm-maximum-witness` extracts a matching of the
computed size. The total theorem `bm-maximum-optimal` takes any
matching on any induced left subset and proves that its cardinality
is at most the computed maximum. Its proof locates the subset in the
complete enumeration and uses a bound or rules out a certified rejection.
A checked query computes the optimum of one when two vertices compete
for the same neighbor.

Load `matching-subsets.elf` and `matching-maximum.elf` after
`matching-decide.elf`. The maximum proof also uses order lemmas
from `gcd.elf`.

## Constructive check of Hall's inequalities

[The Hall checker](../math/matching-hall-test.elf) enumerates all left
subsets, computes their exact neighborhoods, and compares their
cardinalities. A negative answer carries a subset with strictly fewer
neighbors than vertices. `bm-deficient-refute` uses such a certificate
to contradict any purported full matching. A positive answer carries
an inequality for every subset in the enumeration, and
`bm-hall-satisfied-cover` derives the inequality for any supplied left
subset and covering right set. The negative query identifies both
competing left vertices and their singleton neighborhood.

Load `matching-hall-test.elf` after the subset enumeration. This
certificate system decides Hall's condition separately from the
matching search.

### Edge deletion lemma

For two distinct edges at the same left vertex, consider the graphs
obtained by deleting each edge separately. If both graphs produce
deficient subsets, either one of those subsets already gives a short
cover in the original graph, or both subsets contain the changed
vertex. In the latter case the union of the two original right covers
covers the union of the left subsets. The intersection of the right
covers covers the intersection of the left subsets after dropping
the changed vertex. The left sizes lose one in total, and the right
sizes are unchanged in total. Since both deleted graphs had a deficit
of at least one, the two original Hall inequalities cannot both hold.

The total theorem `bm-hall-double-delete-refute` checks this argument.
Load `matching-hall-sufficient-masks.elf`,
`matching-hall-sufficient-delete.elf`, and
`matching-hall-sufficient-obstruction.elf` after the Hall checker.
