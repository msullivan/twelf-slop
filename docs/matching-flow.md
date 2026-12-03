# Bipartite matching by integral unit flow

Load `matching-flow-selection.elf` and `matching-flow-loads.elf`
after the matching, finite-map, and max-flow signatures. The
middle-layer model assigns zero or one unit to each present
adjacency entry. Absent entries cannot carry flow. Each left row
sends zero or one unit in total. The model records the number of
selected edges and all right-side loads.
[Middle-layer selections](../math/matching-flow-selection.elf)

The closed-world total `bf-selection-matching` takes such a
selection and a proof that all right loads are at most one.
It returns an existing `bm-best` partial matching of exactly
the selected size. The closed-world total `bf-matching-selection`
takes a partial matching and a right-sized zero vector and
returns a unit selection of the same size with right loads
at most one. The proofs identify right loads with fiber counts
of the finite edge map, so an overfull right vertex corresponds
to two distinct left positions selecting it.
[Load and matching equivalence](../math/matching-flow-loads.elf)
