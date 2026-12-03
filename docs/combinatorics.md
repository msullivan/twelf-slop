# Finite combinatorics

## Constructive pigeonhole principle

[The signature](../math/pigeonhole.elf) represents a finite map from
`M` positions into `N` values as a length-indexed vector of finite
indices. A collision consists of two lookup derivations at strictly
ordered domain positions with exactly the same codomain value.
`ph-pigeonhole` takes a proof that `N < M` and a finite map and
constructs a collision. Twelf checks totality in the empty LF world.

The proof searches the tail for the first entry's value. If it finds
that value, it returns the first entry and the matching position.
Otherwise it removes the used value from the codomain and relabels
every tail value through the remaining ordered indices. It recurses
on the smaller map and size inequality, then transports the resulting
lookups back to the original map. A concrete query checks the collision
between the second and third entries of the vector `(0, 1, 1)`.

Load `math/nat.elf`, `computability/partial-recursive.elf`, and
`math/pigeonhole.elf` in that order. The second file supplies the
finite index type.
