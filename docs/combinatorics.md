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

## Finite injections

[The injection development](../math/pigeonhole-injections.elf) defines
a certificate obtained by repeatedly removing the first value and
restricting the tail's codomain. Twelf checks the following.

- `ph-injection-decide` constructs an injection certificate or a collision
  for every finite map.
- `ph-injection-refute` shows that both results cannot hold for the same map.
- `ph-injection-size` and `ph-injection-prefix` give both directions of
  the finite cardinality criterion. An injection from `M` to `N` exists
  exactly when `M ≤ N`.
- `ph-injection-square-onto` takes an injection between two finite sets
  of equal size and a codomain value. It constructs a preimage and its
  lookup derivation.

The concrete query checks injectivity of `(2, 0, 1)`, exercising removal
of a value other than the first codomain index. Load
`math/pigeonhole-injections.elf` after `math/pigeonhole.elf`.

## Finite surjections

[The surjection development](../math/pigeonhole-surjections.elf) scans
the map once per codomain value and records its selected preimage.
The resulting right inverse is certified by a vector of lookup
derivations. A negative result gives a specific absent value and
evidence that every entry differs from it.

- `ph-surjection-decide` decides surjectivity. `ph-surjection-preimage`
  obtains a preimage of any requested value, and `ph-surjection-refute`
  shows that an absent value rules out a surjection.
- `ph-section-injective` constructs an injection certificate for the
  right inverse. `ph-surjection-size` then proves `N ≤ M` for any
  surjection from `M` positions onto `N` values.
- `ph-surjection-square-inj` shows that a surjection between equal-sized
  finite sets is injective. Together with
  `ph-injection-square-onto`, this gives both directions.

The concrete query checks that value one is absent from the map
`(0, 0)` into two values. Load `math/pigeonhole-surjections.elf`
after `math/pigeonhole-injections.elf`.
