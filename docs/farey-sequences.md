# Finite Farey sequences

For each positive bound `B`, the Farey sequence contains exactly the
reduced fractions `n/d` with `0 <= n <= d` and `1 <= d <= B`, in
increasing order. The development constructs this sequence by finite
Stern–Brocot subdivision between `0/1` and `1/1`.

[math/stern-brocot.elf](../math/stern-brocot.elf) constructs the subdivision
tree. An interval with endpoints `u/v < p/q` and determinant
`p*v - u*q = 1` splits at `(u+p)/(v+q)` when `v+q <= B`.
`nat-sb-mediant-determinants` verifies the unit determinant for both
children. Otherwise the interval becomes a leaf and stores the strict
bound `B < v+q`. Child denominator sums increase by at least one.
`nat-sb-tree-fueled` uses this increase to decrease structural fuel,
and `nat-sb-tree-witness` constructs a finite tree for every bound
and every ascending unit-determinant interval with positive denominators.

[math/stern-brocot-frontier.elf](../math/stern-brocot-frontier.elf) flattens
the tree's leaves into an ordered chain of adjacent endpoints. The two
children share their parent's mediant, which appears at their join.
`nat-sb-frontier-increasing` certifies strict rational increase from
each starting vertex to every later vertex. Each edge has determinant
one, and `nat-sb-frontier-edge-empty` uses the Farey denominator bound
to rule out any fraction of denominator at most `B` between its endpoints.

[math/stern-brocot-coverage.elf](../math/stern-brocot-coverage.elf) searches
the tree by comparing exact cross products with each mediant.
`nat-sb-cover` proves that an admissible interior query appears as an
equivalent fraction. At a leaf, an interior query would have denominator
at least the sum of the endpoint denominators, contradicting the leaf's
cutoff. `nat-sb-frontier-cover` transports the found node to the chain.

[math/stern-brocot-farey.elf](../math/stern-brocot-farey.elf) adds the
unit-interval boundaries and proves the exact membership characterization.
`nat-sb-farey-cover` finds each admissible reduced numerator and
denominator as that exact pair, using Bézout to equate reduced pairs
with equal cross products. `nat-sb-farey-sound` certifies the unit
interval, denominator bound, and gcd-one property of every emitted pair.
`nat-sb-enumerate` returns the sequence as a list of natural-number
pairs. Its bound argument is the predecessor of the positive bound.

Queries check `F1 = [0/1, 1/1]` and
`F4 = [0/1, 1/4, 1/3, 1/2, 2/3, 3/4, 1/1]`. A search query
finds the exact pair for `3/4` in `F4`. Load the four modules in the
order linked above, after `continued-fraction-farey.elf`.
