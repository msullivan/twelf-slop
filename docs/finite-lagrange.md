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
