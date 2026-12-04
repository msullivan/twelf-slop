# Maximal proper subgroups of finite p-groups

The theorem `rpm-maximal-normal` proves normality for an enumerated
proper subgroup of a runtime group of order (p^e). Its maximality
certificate uses the generation characterization. For every ambient
label, the certificate either gives subgroup membership or gives,
for every ambient element, a product expression over the subgroup
and that label. The theorem also takes the subgroup's identity,
multiplication and inverse closure and an explicit outsider.

The checked normalizer condition finds an outsider whose conjugation
preserves the subgroup. The maximality certificate expresses every
ambient actor as a product of this outsider and subgroup members.
The proof composes their conjugation tables, returning a complete
closure table for any requested ambient actor. Applying the same
statement to its inverse gives the reverse inclusion under conjugation.

The product closure of conjugation tables is in
[runtime-group-normalizer-closure.elf](../math/runtime-group-normalizer-closure.elf).
The generation and normality theorems are in
[runtime-group-maximal-normal.elf](../math/runtime-group-maximal-normal.elf).

The theorem `rpm-maximal-prime-cyclic` finds an outside normalizing
generator whose (p)-th power belongs to the subgroup. It also returns
the ambient generation witnesses for that specific generator. The
proof uses the first central-series kernel outside the subgroup.
Its image in the preceding quotient is a member of the central
cyclic subgroup of order (p). See
[runtime-group-maximal-period.elf](../math/runtime-group-maximal-period.elf).

`rpm-cyclic-covers` proves coverage by the (p) translates of the
subgroup by the generator's powers with exponents below (p).
It rewrites a generation witness as a subgroup element times a
power, then absorbs multiples of (p) into the subgroup factor.
See [runtime-group-maximal-translates.elf](../math/runtime-group-maximal-translates.elf).

The theorem `rpm-maximal-index` returns the exact equation
(pcdot |H|=|G|). A Euclidean argument proves that a positive
exponent smaller than (p) cannot send the generator back into (H).
Cancellation then proves that different bounded power translates
are disjoint. The checker enumerates all (pcdot |H|) products and
proves that their labels are distinct and that the resulting list and
the ambient range embed into one another. The subgroup enumeration
is required to have distinct labels.

The arithmetic and disjointness proof is in
[runtime-group-maximal-nonreturn.elf](../math/runtime-group-maximal-nonreturn.elf).
The catalog and its exact cardinality are in
[runtime-group-maximal-grid.elf](../math/runtime-group-maximal-grid.elf) and
[runtime-group-maximal-index.elf](../math/runtime-group-maximal-index.elf).
