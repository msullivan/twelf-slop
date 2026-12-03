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

Continue with `edmonds-karp-path.elf` and `edmonds-karp-solve.elf`.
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
