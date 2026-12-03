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

The cardinality formula ((p^r-1)/(p-1)) remains open in this development.
The proofs here give normalized coordinates for given maximal subgroups.
Counting requires an enumeration of nonzero dual coordinate vectors and a
checked correspondence between their scalar classes and the subgroups.
