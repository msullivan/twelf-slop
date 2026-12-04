# Maximal subgroups and functionals

For a finite runtime group of order (p^e) and any maximal proper subgroup
(H), the maximal-subgroup coordinate construction gives a surjective additive
map from the group to the residues modulo (p). It gives a witness for each
residue, proves that the kernel is (H), and identifies equal residues with
equality of (H)-cosets. It descends through the Frattini quotient since the
Frattini subgroup is contained in every maximal subgroup.
See `math/runtime-group-maximal-functional.elf`.

The construction can use any specified element outside (H), assigning that
element residue one. For two such choices, the residue of the first chosen
element in the second coordinate system is positive and scales the first
coordinate map into the second. Given an ordered generating list, the
normalization theorem locates its first element outside (H) and uses that
element as the specified choice. See
`math/runtime-group-maximal-functional-scale.elf` and
`math/runtime-group-maximal-functional-normalize.elf`.

The subgroup theorem relates maximality to the Frattini rank flag. An
index-(p) overgroup of the Frattini subgroup is maximal. Any complete flag
from a maximal proper subgroup to the whole group has one step, and any
one-step complete flag from an overgroup of the Frattini subgroup gives a
maximal proper subgroup. See `math/runtime-group-frattini-hyperplanes.elf`.

Normalized nonzero vectors of length (r) are ranked by the position of their
first one, followed by the digits of the free suffix. The rank and unrank
relations give a bijection with a bounded ordinal type of size (C). The
geometric count satisfies ((p-1)C+1=p^r). The zero-length case has count
zero. See `math/projective-vector-count.elf`.

A normalized maximal-subgroup functional gives such a vector by evaluation on
a fixed ordered generating list. Two systems with the same rank on this list
agree on the entire group, since their common evaluation extends through
multiplication to every generated word. Consequently they have the same
kernel. A generating list lifted from a Frattini basis gives a length-(r)
vector when the quotient has rank (r). See
`math/runtime-group-maximal-functional-vectors.elf`.

Multiplication in the Frattini quotient adds bounded coordinates modulo
(p). The coordinate proof rearranges the two prefix products modulo the
Frattini subgroup and uses the exponent-(p) law to reduce each digit sum.
It also applies to arbitrary ambient elements equivalent to their coordinate
representatives. See `math/runtime-group-frattini-coordinate-add.elf`.

The dot product with a given dual vector respects the Frattini coset,
preserves addition modulo (p), and takes its prescribed values on basis
generators. Every normalized nonzero dual vector has a basis actor of value
one, whose powers produce all residues. Filtering the ambient enumeration for
zero gives a distinct subgroup enumeration. Adjoining the value-one actor to
this kernel generates the whole group, so the kernel has index (p) and is
maximal. See `math/runtime-group-frattini-dot.elf` and
`math/runtime-group-frattini-dual-{basis,fibers,kernel,realization}.elf`.

The rank realization returns a maximal subgroup whose canonical normalized
evaluation has the original projective rank. Every proper maximal subgroup
admits such a rank. Two ranks agree exactly when their subgroups have the same
members, irrespective of enumeration order. The basis and count builder
therefore gives the exact number of maximal subgroups as ((p^r-1)/(p-1)),
including zero when (r=0). See
`math/runtime-group-frattini-dual-roundtrip.elf`,
`math/runtime-group-frattini-dual-uniqueness.elf`, and
`math/runtime-group-maximal-count.elf`.
