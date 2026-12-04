# Finite directed graphs and breadth-first search

The graph is a finite list of directed edges with natural-number vertex
labels. A path is a sequence of edges, including the length-zero path
from any label to itself. Duplicate edges, loops, and isolated labels
are allowed.

The bounded procedure checks lengths in increasing order, starting at
zero. For a positive length it scans the edges ending at the current
target and checks for a prefix of one less edge. This is a layered
search, with recomputation instead of a stored frontier. It returns
the first path it finds together with a certificate rejecting every
shorter length, or a certificate rejecting every length through the
bound. The backward scan respects edge direction.

The files load in this order, after `math/nat.elf`.

- [graph.elf](../math/graph.elf) defines graph edges, exact-length paths,
  and a total equality decision for labels.
- [graph-bfs.elf](../math/graph-bfs.elf) checks totality of the procedure
  for an individual path length.
- [graph-bfs-correct.elf](../math/graph-bfs-correct.elf) checks totality
  of bounded breadth-first search and the contradiction theorems
  `graph-shortest-sound` and `graph-bounded-miss-sound`. The first
  excludes every strictly shorter path when a path is returned. The
  second excludes every path at or below the search bound when it fails.

[graph-finite.elf](../math/graph-finite.elf) adds the global decision
`graph-search`. It also uses `nat-add-witness` from
[euclid.elf](../math/euclid.elf). Load it after the three graph files.

To bound the search, consider the first edge in the list. A path that
uses it can retain its prefix before the first use and its suffix after
the last use, joining them with one use of that edge. Both retained
pieces are paths using only the remaining edges. Thus a bound of
`B` for the tail gives the bound `2B + 1` for the full list. The empty
list has bound zero. Twelf checks this argument in `graph-shorten`,
which takes any path and returns a path between the same endpoints
within the computed budget.

The decision returns a shortest path or a global unreachability
certificate. `graph-unreachable-sound` rules out any path, irrespective
of length, by shortening it and applying the bounded rejection
theorem. The finite bound is deliberately simple and grows
exponentially with the edge-list length. The checker also runs examples
covering a two-edge shortest path in a cyclic graph, an unreachable
pair, and a zero-length shortest path.

[graph-trails.elf](../math/graph-trails.elf) improves the search budget to
the number of edge occurrences. Load it after `graph-finite.elf`.
The shortening procedure maintains a trail together with its unspent
edge occurrences. Extending it consumes one matching occurrence. If
none is left, the procedure finds a prefix ending at an earlier use
of the edge. This deletes a cycle and still reaches the intended
endpoint. Duplicate rows are distinct resources, so the result never
uses a row more than once even when labels coincide.

Twelf checks `graph-shorten-linear`, which proves that every path can
be replaced by one of at most this edge count. The total
`graph-linear-search` uses that count as its automatic budget, and
`graph-linear-miss-sound` excludes paths of all lengths from its
rejection certificate. The layer recurrence still recomputes prefix
queries. An example shortens a six-edge walk with repeated cycles to
its two-edge route.

For tabulated searches, load
[graph-frontier.elf](../math/graph-frontier.elf) after `graph-trails.elf`
and call `graph-frontier-search`. Each layer stores one exact-length
result for the source of each edge. Scanning these stored results
decides which targets are reachable in the next layer. Computing a
new layer uses only its predecessor and avoids recursive prefix
search. The output uses the same shortest-path certificate and the
same linear edge bound, so `graph-shortest-sound` and
`graph-linear-miss-sound` apply directly.
