# Stable merge sort

The generic merge in `templates/merge-sort.gelf` selects the left
head on ties and counts one comparison whenever both lists are
nonempty. The checked theorems build a merge for any two input
lists, preserve sortedness of sorted inputs, establish permutation
of their concatenation, and bound comparisons by the combined
input length. They reuse the order, length, and permutation
judgments from the insertion sort development.

The generic key-projection theorem in
`templates/merge-sort-stability.gelf` takes a sorted left input
and proves that any key's projection of the merged list is the
concatenation of the two input projections. In the right-head case,
a matching right head is strictly below every left entry, so the
left projection is empty. This uses the supplied compatibility
of the comparator and key equality. The natural-key instance
keeps a separate natural payload for distinguishing equal keys.

`math/merge-sort-arith.elf` checks the balanced sizes used by
the recursive sorter. Every length has a ceiling-logarithm
witness. Its level is zero when the length is at most one.
At positive levels, the length is greater than the previous
power of two and at most twice that power. A length at most
twice a capacity splits into its rounded-up and rounded-down
halves, each at most the capacity.

The recursive sorter in `templates/merge-sort-recursive.gelf` uses
a contiguous prefix and suffix of these lengths. The builder
finds the ceiling-logarithm witness, checks both halves fit at
the next lower level, recursively sorts both, and merges them.

- `merge-sort-build-EL` constructs a sorting derivation, output
  list, and comparison count for every closed input list.
- `merge-sort-sorted-EL` certifies nondecreasing output, and
  `merge-sort-permutes-EL` certifies a permutation by adjacent
  swaps.
- `merge-sort-stable-EL` turns a key projection of the input
  into a projection of the output with exactly the same entries
  in the same order. `merge-sort-same-key-order-EL` compares
  any two such projections and gives an equality witness.
- `merge-sort-comparison-bound-EL` returns length evidence for
  both lists and checks that the comparison count is at most
  `n * ceil(log2(n))` for positive lengths. The bound is zero
  for the empty list. The cost proof adds at most one
  comparison per merged item at each level and distributes the
  remaining levels' budget over the lengths of the two children.
  The count measures comparator calls.

The instance in `instances/merge-sort.elf.in` checks an uneven
split with equal-key entries on opposite sides. It checks the
sorted output, the preserved order of the two tied entries,
and the exact count of three comparisons on the three entries.

The generated merge-sort instance follows the existing sorting
instance and `math/merge-sort-arith.elf` in `sources.cfg`. The
arithmetic file uses existing Euclidean arithmetic lemmas.
Run `make -C twelf check` to generate the signatures and verify
them with Twelf.
