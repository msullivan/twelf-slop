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
