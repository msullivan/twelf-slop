# Filtering, mapping, and fold fusion

`templates/list-filter-fusion.gelf` checks stable conjunction of two
filters. `filter-and-build` traverses the input list once and only
calls the second predicate on elements accepted by the first.
`filter-fuse` converts two successive filter derivations to a
conjunctive derivation with the same accepted output. Its rejected
output contains both kinds of rejection in source order.
`filter-unfuse` reconstructs the two partitions and certifies that their
individual rejected lists interleave to the fused rejected list.

`templates/list-interleave.gelf` defines an order-preserving merge of
two lists. The two outputs of a conjunctive filter interleave to its
source. For any interleaving, concatenating its two streams gives a
permutation of the interleaved list, preserving each occurrence.

`templates/list-filter-map.gelf` proves both directions of commutation
between an element-wise map and stable partition. When the element
map preserves acceptance and rejection, mapping a source partition
gives a partition of the mapped list. When the map also reflects
acceptance and rejection, a target partition determines the two
matching source sublists. The proofs provide mapping derivations for
both the accepted and rejected lists.

`templates/list-fold-fusion.gelf` proves forward simulation for left
and right folds over the same list. The premise relates the starting
accumulators and supplies a simulation of each source step by a target
step. The theorem returns a target fold and a relation between the
final accumulators. It permits different source and target accumulator
types.

`instances/list-fusion.elf.in` checks three examples on `[1,0,1]`.
The fused one-then-zero filter rejects the list in source order, and
the two separate reject lists `[0]` and `[1,1]` concatenate to a
permutation of it. Mapping bits to flags commutes with keeping ones
or on flags, and both parity folds agree with the count of two ones.
The generated `build/list-fusion.elf` follows `build/list-laws.elf`.
