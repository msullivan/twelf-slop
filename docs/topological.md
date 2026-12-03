# Directed cycles and topological ordering

[Cycle detection](../math/topological-cycle.elf) scans the finite
edge list. For each edge from `U` to `V`, it uses tabulated
breadth-first search with the linear edge-count bound to check for
a return path from `V` to `U`. Joining that path with the edge
produces a positive-length closed directed walk. It suffices to
refute the existence of a topological order. A self-loop supplies
a closed walk of length one.

The total theorem `ts-cycle-decision` returns either a closed walk
or a table of negative reachability certificates, with one entry
for every edge occurrence. The checked theorem `ts-acyclic-sound`
uses the last edge of a proposed closed walk and rejects the prefix
that would return from its target to its source. It rules out
positive-length closed walks of any length, with duplicate edge
occurrences treated independently.

Load `topological-cycle.elf` after `graph-frontier.elf` and
its prerequisites. The queries check both outcomes.
