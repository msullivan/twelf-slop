# Bottleneck augmentation for maximum flow

Load `edmonds-karp-augment.elf` and `edmonds-karp-residual.elf`
after `max-flow-solve.elf` and its dependencies.

The closed-world total judgment `ek-augment` takes a feasible flow
and a path annotated with capacity-valid additions or cancellations
of a common amount. It returns feasibility for the final assignment
and an addition derivation for the increased value. The balance invariant
tracks a credit of that amount from the current endpoint back to the source.
[Augmentation signature](../math/edmonds-karp-augment.elf)

The residual representation associates every edge position with a
positive capacity. The closed-world total `ek-remaining-start` computes
the exact forward slack and backward flow at every original residual
position. The closed-world total `ek-consume` takes a positional erase
witness and an amount bounded by the chosen entry's capacity. It returns
the updated flow, a move derivation, and the residual entries that remain
available with their existing capacities as lower bounds. Increasing flow
preserves the opposite backward capacity, and decreasing flow preserves
the opposite forward capacity.
[Residual signature](../math/edmonds-karp-residual.elf)

## Shortest paths and the solver

Continue with `edmonds-karp-path.elf`. Load the solver after the distance
and residual-reversal signatures below.
The closed-world total `ek-profile-build` takes a trail and its
initial residual-capacity list. At each step it records the erased
entry's original capacity, and its result tracks the minimum of all
entries consumed so far. The closed-world total `ek-annotate-trail`
applies a common amount bounded by that minimum, keeping the
original capacity of each unconsumed entry as a lower bound.
The closed-world total `ek-bottleneck` takes an exact residual graph
and a shortest source-to-sink path and returns a positive amount, the
updated flow, and its annotated path. The value is the smallest capacity
of the selected residual entries.
[Path profile and replay](../math/edmonds-karp-path.elf)

The closed-world total `ek-solve` starts at zero flow and repeatedly
uses certified breadth-first search and bottleneck augmentation. It
returns a matching flow and cut, together with the number of
augmentations. Its termination argument uses the capacity of the cut
containing just the source. The augmentation count is a lower bound
on the current flow value, and weak duality rules out any further
augmentation once that count reaches the cut capacity. Queries cover
an empty network and single-augmentation networks with equal or
unequal residual capacities along the path.
[Solver and queries](../math/edmonds-karp-solve.elf)

## Shortest-prefix reversals

Continue with `edmonds-karp-distance.elf`. The closed-world total
`ek-prefix-history` restricts the rejection history for a shortest
path to its penultimate vertex. The closed-world total
`ek-shortest-trail` assigns positional erasures to a shortest path
and preserves its length. If an edge had already been consumed, its
earlier use would give a shorter path to the endpoint than the
rejection history permits.

The closed-world total `ek-distance-monotone` is a graph theorem.
Assume every edge of the new graph either occurs in the old graph or
reverses the last edge of an old shortest path prefix from the same
source. Every new path from that source then has an old counterpart
of at most the same length. This includes preservation of
unreachability from the source.
[Shortest-prefix graph lemmas](../math/edmonds-karp-distance.elf)

## Residual updates and critical-edge growth

Continue with `edmonds-karp-reversal.elf`, `edmonds-karp-critical.elf`,
`edmonds-karp-count.elf`, `edmonds-karp-vertices.elf`,
`edmonds-karp-position.elf`, and
`edmonds-karp-solve.elf`. The closed-world total
`ek-bottleneck-reversal` returns an exact construction of the
updated residual graph and a reversal certificate for it. The replay
uses the original shortest path's rejection histories. Each added
residual edge reverses an update along the final edge of a shortest
prefix. Edges that survive retain their classification. The solver
uses this replay through `ek-bottleneck`. Composing its certificate
with `ek-distance-monotone` proves that regular solver
augmentations cannot decrease source distances.
[Residual reversal and replay](../math/edmonds-karp-reversal.elf)

The closed-world total `ek-chain-distance` extends monotonicity
across any finite chain of these reversal certificates. Given an
initial shortest-prefix edge from `U` to `V`, an intervening
shortest-prefix use from `V` to `U`, and the reversal chains
between those graphs and a later graph, the closed-world total
`ek-critical-growth` proves that any later path from the source
to `U` has length at least the initial distance to `U` plus two.
The trace bound below instantiates this finite counting argument.
[Chain and distance growth](../math/edmonds-karp-critical.elf)

The closed-world total `ek-rank-charge-bound` proves the finite
counting argument for a supplied charge trace. Each event chooses
one of the positions in a vector and strictly lowers that position's
budget. If every position starts with the same budget, the trace
length is at most the number of positions times the initial per-position
budget. The intended application associates one position with each
orientation of an original arc, and uses the distance bound minus
the current rank as the budget.
[Finite charge accounting](../math/edmonds-karp-count.elf)

The closed-world total `ek-residual-shortest-size` proves that the
length of any shortest residual path plus one is at most the
number of network vertices. It maps every path position to its
finite vertex index and uses breadth-first rejection histories
to show that each new position visits a vertex absent from its
prefix. The resulting finite injection gives the length bound.
[Shortest-path vertex bound](../math/edmonds-karp-vertices.elf)

The closed-world total `ek-simple-trail-build` constructs an
explicit no-repeated-vertices witness for a shortest trail. The
closed-world total `ek-forward-restoration-find` and
`ek-backward-restoration-find` identify the intervening opposite
move in a finite chain whenever a residual direction reappears.
These witnesses identify the original arc by list position, so a
move on a parallel arc does not qualify as a restoration.
[Trail simplicity](../math/edmonds-karp-vertices.elf) ·
[Positional updates and restoration](../math/edmonds-karp-position.elf)

Load `edmonds-karp-exactness.elf` after the positional proofs. The
closed-world total `ek-sharp-replay` proves that the recorded
capacities remain exact at any vertex avoided by the replay. The
closed-world total `ek-replay-critical` then locates a concrete
move in a shortest bottleneck replay that makes one original
arc position full in its forward direction or empty in its reverse
direction. Its target could not have been visited by the earlier
prefix, so the selected entry's room was exact when consumed.
This witness refers to the flow immediately after that move.
[Exactness and saturation within replay](../math/edmonds-karp-exactness.elf)

Load `edmonds-karp-certificate.elf` after the exactness proof. The
closed-world total `ek-bottleneck-critical` takes the actual
augmentation derivation used by the solver. It returns an original
oriented arc position with positive room in the starting flow and no
room in the final flow, plus a shortest-prefix witness in the starting
residual graph. Freshness of the selected step's target preserves the
initial availability before the step. Freshness of subsequent targets
preserves its saturation after it.
[Critical-position certificate](../math/edmonds-karp-certificate.elf)

Load `edmonds-karp-reuse.elf` after the critical-position certificate.
The closed-world total `ek-bottleneck-restores` takes an augmentation,
an oriented position absent before the augmentation, and the same
position live afterward. It returns a shortest-prefix witness in
the starting residual graph for the opposite direction. The proof
locates the concrete position-restoring step inside the replay.
[Shortest-prefix witness for a restoration](../math/edmonds-karp-reuse.elf)

Load `edmonds-karp-trace.elf` to combine these certificates across
finite augmentation traces. The closed-world total
`ek-critical-repeat` takes two critical events at the same
oriented arc position and a trace between them. The direction was
absent after the first event and live before the second. Some
intervening augmentation therefore crossed the position in the
opposite direction. The second event's rank is at least two greater
than the first. The closed-world total `ek-event-rank-bound`
bounds each event rank using the arity of the network.
[Trace and repeat-growth theorems](../math/edmonds-karp-trace.elf)

Load `edmonds-karp-rank-history.elf` and
`edmonds-karp-bound.elf` after the trace lemmas.
The closed-world total `ek-capacity-independent` bounds any finite
trace of actual shortest bottleneck augmentations on a network
with V vertices and E arcs by **2EV** augmentations. There are
exactly two charge positions per original arc. Each position
starts with budget V, and a critical event replaces its budget
with V minus its rank minus one. Repeated-critical rank growth
makes that replacement a strict decrease. The number of
augmentations equals the number of charges, so it is bounded
by the initial sum of budgets.
[Rank histories](../math/edmonds-karp-rank-history.elf) ·
[Capacity-independent bound](../math/edmonds-karp-bound.elf)

Load `edmonds-karp-solve-bound.elf` after the solver. The closed-world
total `ek-solve-loop-trace` reads a solver derivation and reconstructs
its shortest bottleneck augmentation trace at exactly the reported
count, ending at the feasible assignment in the returned solution.
Uniqueness of exact residual constructions aligns the independently
rebuilt residual graph at each iteration. The closed-world total
`ek-solve-count-bound` applies the **2EV** theorem to that actual
solver trace. The solver's termination fuel still comes from the
fixed cut, while the checked count bound depends only on the network
shape.
[Bound on solver derivations](../math/edmonds-karp-solve-bound.elf)
