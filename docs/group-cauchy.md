# Product-one tuples in a finite group

The checked finite group interface uses a finite enumeration of natural
identifiers, an identity, and closed, functional multiplication.
The tuple proof also uses the two identity laws, associativity, inverse
construction, and cancellation. The Gelf parameters specify the exact
totality contracts used by the proof.

Every valid prefix has a unique completing letter that makes the
product of the full tuple the identity. The construction computes the
prefix product and appends its inverse. Removing the final letter from
a valid tuple gives a valid prefix and a group member.

Moving the first letter to the end preserves the product-one condition
and group membership. A tuple is fixed under this step exactly when all
its entries are equal. A fixed product-one tuple of length `n` therefore
gives a group member with `n`-th power the identity. The first checked
example completes `[1]` to `[1,3]` in the cyclic group of order four and
rotates it to `[3,1]`.
[Tuple operations](../math/group-tuple.elf) ·
[Group proofs](../templates/group-cauchy-tuples.gelf) ·
[Checked instance](../instances/group-cauchy.elf.in)

The tuple rank uses the position of each letter in the duplicate-free
group enumeration. It combines head and tail ordinals by checked finite
products. Ranking the prefix and appending its forced inverse give a
bijection between product-one tuples of length `n+1` and the interval
of size `|G|^n`. Both directions are total and unique. The checked
order-four example ranks and unranks `[1,3]` at index one among the
four product-one pairs.
[Finite alphabet tuple ranks](../math/group-tuple-rank.elf) ·
[Product-one tuple ranks](../templates/group-cauchy-tuple-rank.gelf)

A nonidentity group element whose prime power is the identity has
exactly that prime order. The checked minimality theorem refutes a
smaller positive killing exponent. It uses the modular inverse of that
exponent to write a multiple of it as one plus a multiple of the prime,
and compares the resulting group powers.
[Prime-order proof](../templates/group-cauchy-order.gelf)

Exactly one rotation per tuple entry restores the tuple. The cycle proof
tracks the original and rotated order as two concatenations. At each
step, it moves the first element of the remaining suffix to the
processed prefix. A single rotation is functional and injective.
[Rotation cycles](../math/group-tuple-cycle.elf)

The finite-action bridge tabulates rotation on the exact ranked tuple
universe. Every table lookup denotes a rotation of the tuple at that
ordinal. The table is injective, and the checked global period is the
tuple length. These certificates use finite endomap powers.
[Finite-action bridge](../templates/group-cauchy-action.gelf)

The all-identity tuple gives a designated fixed rank.
Decoding a different fixed rank gives a constant product-one tuple
at a nonidentity letter. The letter is returned with its exact
prime-order certificate. An example checks the extraction of
the element two of order two in the cyclic group of order four.
[Identity fixed point](../templates/group-cauchy-identity.gelf) ·
[Prime-order extraction](../templates/group-cauchy-extract.gelf)

## Constructive Cauchy theorem

`group-cauchy` takes primality and divisibility of the group order and
returns an enumerated group member of exact prime order. For prime
`p`, the rotation action has a universe of `|G|^(p−1)` product-one
tuples, so its universe size is divisible by `p`. The prime-period
orbit proof partitions the universe into singleton fixed points and
orbits of length `p`. It counts both kinds, then finds a fixed point
distinct from the all-identity tuple. The resulting constant letter is
nonidentity, its `p`-th power is the identity, and the prime-order
certificate rules out every smaller positive exponent.

The end-to-end order-four example takes only primality of two and a
divisibility witness for four, then returns the element two of exact
order two.
[Prime-period orbit counting](../math/cyclic-orbit-fixed.elf) ·
[Cauchy theorem](../templates/group-cauchy-theorem.gelf) ·
[End-to-end example](../instances/group-cauchy-theorem.elf.in)
