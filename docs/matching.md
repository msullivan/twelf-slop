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
