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

## Sorting and exact vertex coverage

For an acyclic graph, the [order certificate](../math/topological-order.elf)
records a list of distinct labels in which no later vertex has a path
to an earlier one. The [insertion proof](../math/topological-insert.elf)
places a fresh label before the first vertex it reaches. A vertex
in that suffix cannot reach the new label, since it would then reach
the existing head of the suffix. The head itself cannot reach the
new label because the two paths would make a closed walk. If the
new label has no path to the current head, the procedure keeps the
head and uses the recursively computed insertion in its tail.

An arrangement certificate records each insertion or skipped duplicate.
The checked [membership theorems](../math/topological-members.elf)
prove that the result contains every input label and that every result
label came from the input. The order certificate separately records
absence of each head from its tail, so each label occurs once.

The total theorem `ts-topological` either returns a positive-length
closed walk or returns an ordered list, the arrangement certificate,
and a certificate that the source of every edge precedes its target.
It accepts an explicit list with a witness that every edge endpoint
occurs. The total entry point `ts-topological-all` constructs this
witness by collecting the edge endpoints and appending a caller's
list of additional labels, such as isolated vertices. The queries
check a DAG with a duplicate edge and an isolated vertex, and a
self-loop. The theorem `ts-order-excludes-cycle` refutes any
positive closed walk directly from the order and edge certificates.
Its last edge requires its source before its target, while the
preceding path would go back from the target to that source.

After `topological-cycle.elf`, load
[order certificates](../math/topological-order.elf),
[insertion](../math/topological-insert.elf),
[membership](../math/topological-members.elf), and
[the solver](../math/topological-sort.elf).
