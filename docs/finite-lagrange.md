# Finite partitions and Lagrange's theorem

[Stable finite filtering](../math/finite-partition.elf) takes a
finite class enumeration and an input list of natural element
identifiers. Each occurrence appears in exactly one output, with
its original order preserved within the selected or remaining
list. Every selected element belongs to the class, and every
remaining element is absent from it. The two output lengths add
to the input length. Each output inherits absence and
duplicate-freeness from its input.

If an entire duplicate-free class is contained in a duplicate-free
input, the selected output has exactly the class's cardinality.
The proof constructs inclusions in both directions. The independent
lemma `finite-embed-size` bounds a duplicate-free list's length
by the length of any list into which it embeds. It removes the
target occurrence of each source element in turn and preserves
the embedding of the remaining source elements.

Load `math/finite-partition.elf` after `math/wilson-pairing.elf`.
The latter supplies finite lists, decidable membership and deletion.

## Constructive Lagrange theorem

The [coset template](../templates/finite-coset.gelf) uses finite
duplicate-free enumerations of a group and subgroup by natural
identifiers. The Gelf parameters specify multiplication and the
laws used in the proof: a total, functional, closed operation,
right identity, associativity, and left cancellation. The
subgroup contains the unit and is included in the group, closed
under products, and closed under taking right inverses. Those
operations and laws are checked `%total` contracts on the stated
finite memberships. Equality of element identifiers is decidable.

For each representative `X`, the template enumerates the left
coset `XH` by translating every subgroup member `H` to `X*H`.
It checks that each subgroup element has an image, that every
enumerated coset element has a subgroup preimage, and that equal
images determine equal preimages by cancellation. Multiplication
functionality gives a unique image. The enumeration inherits
duplicate-freeness, contains exactly the elements equivalent to
`X`, and has exactly as many positions as the subgroup. The
equivalence relation is reflexive, symmetric, transitive, and
decidable by lookup in the computed coset.

The [uniform-class template](../templates/finite-classes.gelf)
uses these facts to partition the entire group. It repeatedly
takes a representative from the remainder and stably filters
out its class. The checked saturation invariant says that if a
representative remains, then every equivalent element of the
universe remains. Thus no selected class is truncated by previous
deletions. A finite decreasing length bound makes the recursion
total. The final partition certificate records the removed
classes, their counts, and that their common cardinality is the
subgroup order. The theorem outputs a natural multiplication
witness `coset-count * subgroup-order = group-order`, and a
corollary gives the corresponding divisibility witness. The
uniform-class proof also applies independently to any supplied
equivalence relation with all full classes enumerated at a common
size.

[The checked instance](../instances/finite-lagrange.elf.in) uses
the cyclic group of order four and its subgroup containing zero
and two. Its operation table verifies both identities and
two-sided inverses. The queries enumerate the coset of one as
one and three, reject zero from that coset, and compute index two
and a divisibility witness. Generate `build/finite-lagrange.elf`
from that invocation file and load it after
`math/finite-partition.elf`.

The uniform-class template also extracts a transversal with one
representative per partition step. Every representative occurs
in the input, every input element is equivalent to a representative,
and any two different positions of the transversal are inequivalent.
The group instance computes representatives zero and one and locates
three in the class represented by one.

## Orbit–stabilizer

[Finite action fibers](../templates/finite-action-fiber.gelf)
filter a finite source enumeration by equality to a chosen image.
Soundness and completeness of membership identify exactly the
source elements with that image. In particular, applying the fiber
construction to the map `g ↦ g·p` at target `p` computes the
stabilizer enumeration.

[The action proof](../templates/finite-orbit-action.gelf) works
with an enumerated finite group and point set, a checked left
action, and a fixed base point. It takes the enumerated subgroup
with soundness and completeness witnesses for fixing that point.
It checks that `g·p = h·p` exactly when `g` and `h` belong to
the same left coset of the stabilizer. In the reverse direction
it constructs the subgroup witness `g⁻¹h` and the equation
`g(g⁻¹h)=h`.

[The orbit theorem](../templates/finite-orbit-stabilizer.gelf)
maps the checked coset transversal into the point set. The fiber
equivalence makes the image list duplicate-free. The resulting
enumeration contains only points reached by the action and
contains every point reached by a group element. Its length is
the coset count, so the theorem returns a natural multiplication
witness `orbit size × stabilizer size = group size`.

The cyclic order-four instance acts on two points through
reduction modulo two. At base point zero, the computed fiber is
`{0,2}` and the orbit is `{0,1}`. Its orbit-stabilizer query
checks both sizes and locates the image of group element three
in the orbit. The same Gelf invocation file generates the
Lagrange and orbit signatures in dependency order. The build
target also depends on `finite-action-fiber.gelf`,
`finite-orbit-action.gelf`, and `finite-orbit-stabilizer.gelf`.

## Nested runtime subgroups

`templates/sylow-runtime-lagrange-classes.gelf` constructs the left cosets of
a certified runtime subgroup `P` inside a certified runtime subgroup `N`,
given an embedding of their finite enumerations. Equivalence is witnessed
by `y = xh` with `h` in `P`. The class enumeration translates the elements
of `P` by `x`, proves closure in `N`, and uses cancellation to retain
distinctness. These classes instantiate the existing finite runtime
partition. Each has exactly `|P|` positions.

`templates/sylow-runtime-lagrange.gelf` tallies the partition and returns
the explicit index and equation `|N| = [N:P] · |P|`. Its
`sc-runtime-subgroup-divides-*` corollary returns a `nat-factor` certificate.
The generated C4 instance checks that the trivial subgroup has index two
in the proper subgroup containing zero and two.
