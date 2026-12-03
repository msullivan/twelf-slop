# Selecting a nondivisible size from a finite partition

`finite-size-choose` takes an exact sum of a list of class sizes and a
positive division remainder for the total. It returns a `wilson-member`
witness for an occurrence in the same list and a positive remainder for
the size at that occurrence. The divisor can be any positive natural.

The scan tests the head size using canonical Euclidean division. A
nonzero remainder selects that occurrence immediately. If the head
divides exactly, the scan proceeds into the tail. When all sizes divide
exactly, their sum has an explicit factorization. Uniqueness of the
division remainder excludes this last case when the total has a positive
remainder.

For an exact orbit partition, use the list of recorded orbit sizes and
its `finite-count-sum` derivation. Transport the selected membership
witness through the correspondence with the partition. Distinct orbits
can have equal cardinalities. The membership proof identifies the
selected occurrence by its position in the list.

Load `math/finite-size-selection.elf` after `math/finite-incidence.elf`,
which defines `finite-count-sum`, and `math/gcd.elf`, which provides
factorization and closure under addition.
