# CNF satisfiability reduces to clique

For a finite CNF (F), the reduction makes one vertex for each literal
occurrence. A vertex carries the clause position and the signed variable.
It joins two vertices exactly when they belong to different clauses and
their literals are not opposite signs of the same variable. The requested
clique size is the number of clauses in (F).

The development accepts arbitrary finite CNFs. A width-three input has at
most three vertices per clause. In the triangular adjacency table, a graph
on (n) vertices has exactly (n(n-1)/2) entries, one for each unordered
pair of distinct vertices. The checked count uses the recurrence
(T(0)=0) and (T(n+1)=n+T(n)).

## Checked interface

| Theorem | Claim |
| --- | --- |
| `sl-reduction-build` in [sat-clique.elf](../logic/sat-clique.elf) | Given a CNF, returns the clique target, the exact vertex count, the adjacency table, and a certificate of the construction. |
| `sl-enumerate-project` in [sat-clique-occurrence.elf](../logic/sat-clique-occurrence.elf) | A vertex label identifies a literal in the indicated input clause. |
| `sl-graph-color` and `sl-graph-realize` in [sat-clique-graph.elf](../logic/sat-clique-graph.elf) and [sat-clique-forward.elf](../logic/sat-clique-forward.elf) | For an ordered pair, adjacency holds exactly when the clause tags differ and the literals are compatible. |
| `sl-reduction-forward` in [sat-clique.elf](../logic/sat-clique.elf) | Given a satisfying assignment, selects a true literal occurrence in every clause and returns a clique of the target size. |
| `sl-reduction-back` in [sat-clique.elf](../logic/sat-clique.elf) | Given a clique of the target size, returns an assignment that satisfies the original CNF. |
| `sl-clique-covers` and `sl-chosen-true` in [sat-clique-selection.elf](../logic/sat-clique-selection.elf) and [sat-clique-reverse.elf](../logic/sat-clique-reverse.elf) | A target-size clique has one selected occurrence from each clause, and the recovered assignment makes every selected occurrence true. |
| `sl-reduction-width-bound` and `sl-table-size-build` in [sat-clique.elf](../logic/sat-clique.elf) and [sat-clique-size.elf](../logic/sat-clique-size.elf) | A width-three input with (c) clauses has at most (3c) vertices. Any output adjacency table has the exact triangular entry count. |

For the forward direction, the selected occurrences appear in clause order.
Two true literals under one assignment are compatible, so every selected
pair has an edge. For the reverse direction, the clause tags of the clique
are an injection from a finite set of positions to an equally sized set of
clause tags. The checked finite pigeonhole library makes this injection
surjective. The recovered assignment sets a variable to true exactly when a
selected occurrence uses it positively. A selected negative occurrence has
no corresponding selected positive occurrence.

The empty CNF maps to the graph with no vertices and target size zero.
An empty clause adds one to the target size and contributes no vertices.
Repeated literals have separate occurrence vertices, and a repeated pair
in the same clause has no edge. The checker evaluates these cases and a
pair of complementary unit clauses in
[sat-clique-examples.elf](../logic/sat-clique-examples.elf).

The size theorems count graph vertices and adjacency entries. The checked
input and output are inductive CNFs and finite tables. Bit-level
serialization and a native reduction-machine running-time bound remain
separate proof obligations.
