# Finite antichains and chain partitions

Load `dilworth-antichain.elf` and `dilworth-chain-map.elf` after
the matching-to-flow and König developments. A square Boolean
graph represents the strict relation on its common finite
vertex set. A `dw-antichain` is a mask whose selected vertices
have no relation edge between them.

The closed-world total `dw-konig-antichain` uses the vertex cover
paired with a maximum matching by `kc-solved`. It selects vertices
chosen by neither side of the cover. If an ordered edge joined two
of them, its left endpoint would be uncovered and its right
endpoint would not cover it. The selected set's size plus the
matching size is at least the carrier size.
[Antichains from covers](../math/dilworth-antichain.elf)

A `dw-chain-map` assigns a chain label to every vertex, uses every
label, and certifies that distinct vertices sharing a label are
comparable. `dw-chain-antichain-bound` proves that any given
antichain has size at most the number of labels in any such
partition. It restricts the label assignment to the antichain
and refutes collisions between distinct vertices. The closed-world
total `dw-tight-antichain` constructs an equal-sized antichain
when supplied a chain partition whose size plus the maximum matching
size is exactly the carrier size. Constructing that partition is
the remaining direction of the finite Dilworth argument.
[Chain-map bound and conditional equality](../math/dilworth-chain-map.elf)
