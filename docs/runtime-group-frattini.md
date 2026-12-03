# The Frattini subgroup of a finite runtime group

`rft-frattini-build` constructs the Frattini subgroup as an explicit,
duplicate-free list of bounded group labels. It returns the complete
identity, multiplication and inverse witnesses. The witness retained
with the list gives both directions of the intersection characterization.
A listed element belongs to every maximal proper subgroup. An omitted
ambient element comes with a maximal proper subgroup that excludes it.
The construction works for arbitrary finite runtime groups, including
finite (p)-groups.

The same list has the nongenerator characterization.
`rft-intersection-nongenerator` takes a listed element (a) and a
subgroup (H). If (H) together with (a) generates the ambient group,
it proves that (H) already contains the whole group.
`rft-intersection-outside-generates` supplies the converse witness:
if (a) is missing from the Frattini list, it returns a maximal
subgroup missing (a), and generation witnesses for that subgroup
together with (a).

The construction enumerates all subsets of the ambient labels and
saturates each subset under multiplication, including the identity.
To test an element, it checks the relative generation criterion at
each resulting subgroup. A useful generator for a proper subgroup
yields a witness to omit the tested element. Otherwise the test
retains certificates for all branches. The proof follows the choices
of any specified subgroup to its corresponding leaf, so the result
covers arbitrary enumerations of subgroups. The subset search is
exhaustive.

- [Seed saturation](../math/runtime-group-frattini-seeds.elf)
- [Subset catalog](../math/runtime-group-frattini-catalog.elf)
- [Element decision](../math/runtime-group-frattini-test.elf)
- [Completeness for arbitrary subgroup enumerations](../math/runtime-group-frattini-cover.elf)
- [Intersection and nongenerator characterization](../math/runtime-group-frattini-intersection.elf)
- [Subgroup construction](../math/runtime-group-frattini-subgroup.elf)
