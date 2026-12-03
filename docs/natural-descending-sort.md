# Bidirectional natural runs

`templates/natural-descending-reverse.gelf` checks accumulator reversal
for strictly decreasing runs. Each step moves one element and performs no
key comparisons. The reversed run is sorted, and reversal is a permutation
of the original run. Stability follows because a strict descent makes any
given key occur at most once in that run. The checked theorem
`run-reverse-onto-stable-EL` preserves each key's projection even when the
run is reversed onto an arbitrary suffix.

The generated instance `build/natural-descending-sort.elf` follows
`build/natural-merge-sort.elf`. It checks sorting keys `[1,0]` by reversal
and preserving the corresponding projection at key `1`.
