# A central series in the original runtime group

`rtn-listed-normal-series-build` constructs a series of length \(e\)
in the supplied finite group of order \(p^e\). The series starts at
the identity subgroup and ends at the whole group. Each subgroup is
a duplicate-free list of natural labels of the **original** bounded
carrier. The construction returns an inclusion between every two
consecutive lists and a witness that the inclusion is strict.

The construction projects the original group through each prefix
of the checked central quotient tower and takes the preimage of the
identity. Each composite projection is surjective and preserves the
identity and multiplication. Its kernel contains the identity and
is closed under multiplication, inverses, and all original-group
conjugations. The finite filter certifies both directions of
membership in the enumerated preimage.

The kernel cosets correspond exactly to the ordinals of the target
quotient. Two original elements have the same image precisely when
one is the other multiplied by a kernel element on the right.
At depth \(d\), the recorded target index \(I\) and factor \(p^d\)
satisfy \(I p^d=\lvert G\rvert\). For two successive kernels the
relative cosets correspond exactly to the length-\(p\) catalog of
the next step's central subgroup. The relative projection gives a
catalog occurrence for every element of the larger kernel, and the
reverse operation finds a preimage for each occurrence. Equality of
relative labels is equivalent to equality of cosets of the earlier
kernel. This certifies the exact adjacent index \(p\).

The factors are central. Conjugating a member of the larger kernel
preserves its coset modulo the smaller kernel, for any conjugating
element of the original group.

[Composite quotient maps](../math/runtime-series-maps.elf) ·
[Kernel closure](../math/runtime-series-kernels.elf) ·
[Relative index](../math/runtime-series-relative.elf) ·
[Full listed series](../math/runtime-normal-series-lists.elf) ·
[Central factors](../math/runtime-series-central.elf)
