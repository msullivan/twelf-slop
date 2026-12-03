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
