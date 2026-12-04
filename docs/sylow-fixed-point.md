# Fixed points of runtime p-subgroups

[Runtime subgroup certificates](../templates/sylow-runtime-subgroup.gelf)
record ambient inclusion, distinctness, identity, and finite tables
for multiplication and inverses.

[Restricted image fibers](../templates/sylow-restricted-fibers.gelf)
identify each fiber of the subgroup action on a runtime subset mask
as a left translate of its stabilizer inside that subgroup.
[Runtime variable-size classes](../templates/finite-runtime-variable-classes.gelf)
partitions a supplied duplicate-free runtime universe into its
complete equivalence classes. The restricted fiber instance applies
this to the runtime subgroup and its same-image equivalence.

[Restricted orbit labels](../templates/sylow-fiber-labels.gelf) give
one natural code per fiber. The codes are distinct and characterize
the translations by the subgroup. The fiber-size product certifies
that each restricted orbit size divides the subgroup order.

[Coset orbits](../templates/sylow-coset-orbits.gelf) use these codes
to partition the runtime coset space into subgroup orbits.
[Fixed-point selection](../templates/sylow-p-fixed-point.gelf) scans
that partition. Each nonsingleton orbit has size divisible by the
prime because its size divides the subgroup's prime-power order.
Singleton orbits yield a mask fixed by every subgroup member.
If the coset-space size is prime-free, the scan must return a
singleton. The output includes the mask's position in the coset
list and its complete fixed-action witness.

Load the generated [C4 instance](../instances/sylow-p-fixed.elf.in)
after the first Sylow theorem and the runtime coset-space module.

The C4 queries exercise both branches of the tally. The order-two
subgroup fixes the only point of a one-coset space. Its action on
the four singleton masks produces two orbits, and the tally
certifies that 2 divides their total size.
