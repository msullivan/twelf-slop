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

The exact number of maximal subgroups remains open. Its remaining direction
is to realize every normalized vector on a Frattini basis as a maximal
subgroup kernel.
