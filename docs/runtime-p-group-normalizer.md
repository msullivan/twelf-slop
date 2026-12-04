# The normalizer condition for finite p-groups

Every proper subgroup of a finite runtime group of prime-power order
is properly contained in its normalizer. The theorem
`rpn-p-group-normalizer-condition` takes a checked runtime group of
order (p^e), a prime witness, an enumerated subgroup with its identity
and multiplication closure, and a bounded ordinal absent from that
enumeration. It returns an explicit outside element, its two-sided
inverse, and checked conjugation tables showing that each preserves
the subgroup. Together the tables prove equality under conjugation.
The input uses identity and multiplication closure, which suffice
for a nonempty finite subset of a group.

The proof follows the central series in the original group. Its first
kernel lies inside the target subgroup, and its last kernel contains
the whole group. At the point where inclusion ceases, take an
element in the next kernel and outside the subgroup. This element and
its inverse act trivially modulo the preceding kernel. Conjugating a
subgroup member therefore multiplies it by an element of that kernel,
which is already included in the subgroup.

The proof and all finite search relations are in
[runtime-group-normalizer.elf](../math/runtime-group-normalizer.elf).
