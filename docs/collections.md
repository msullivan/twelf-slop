# Collections

[The vector template](../templates/vec.gelf) specializes a length-indexed
list to an existing LF element type. The empty vector has index zero.
Prepending an element increments the index. Concatenation is total on
two closed vectors, and `vec-append-length-*` produces a derivation
showing that the result index is the sum of the two input indices.

[The binary tree template](../templates/tree.gelf) specializes an ordered
tree with empty leaves and element labels on internal nodes. Mirroring
is total on closed trees. `tree-mirror-involutive-*` reverses a mirror
derivation, giving a derivation that the mirror of the resulting tree
is the original tree. [The instances](../instances/collections.elf.in)
instantiate the two templates over natural numbers and check concrete queries.

[Finite sets](../math/finite-set.elf) are finite sequences of presence bits
indexed by natural numbers, with absent entries beyond the end. Membership
and insertion are total. Twelf checks that the inserted key is present and
that repeating insertion of the same key yields the same representation.
[Set operations](../math/finite-set-operations.elf) remove a key, compute
union and intersection, and prove exact pointwise membership laws.
Removal makes the requested key absent, preserves all distinct keys,
and is idempotent. Union and intersection combine membership decisions
by disjunction and conjunction, respectively. Examples check an empty
input, clearing a singleton, and merging sets of unequal lengths.

[Finite bags](../math/bag.elf) are finite sequences of counts indexed by
natural numbers, with zero counts beyond the end. Looking up a count and
inserting a copy of an element are total. Twelf checks that insertion
increments the inserted key's count.
[Bag operations](../math/bag-operations.elf) remove one copy of a key
with a decrement that stops at zero, preserving counts at all distinct
keys. Additive union sums per-key counts. Intersection takes their
pointwise minimum, with checked greatest-lower-bound laws. Examples
cover empty inputs, zero counts, positive removal, and unequal-length
operands with a common key.

[Set normalization](../math/finite-set-normalize.elf) trims trailing
absent slots, preserves membership, and gives the same compact
representation for equivalent sets. Extensional comparison proves
equivalence or exhibits a key with different membership decisions.
The original representations still permit trailing default slots.

[Bag normalization](../math/bag-normalize.elf) removes trailing
zero counts and preserves all multiplicities. Equivalent bags
normalize to equal compact representations. An extensional
comparison either proves count-preserving equivalence or supplies
a key where the counts differ. The boundary examples keep internal
zeros, discard trailing zeros, and exhibit a later distinguishing key.

[Set cardinality](../math/finite-set-cardinality.elf) counts present
slots and is invariant under extensional equivalence. Insertion adds
one exactly for an absent key, and removal subtracts one exactly for
a present key. The checker proves the inclusion–exclusion equation
`|A ∪ B| + |A ∩ B| = |A| + |B|` for the existing union and intersection
operations. These laws apply to compact sets and padded representatives.

[Subset decision](../math/finite-set-subset.elf) produces either an
inclusion proof or a key present only in the left operand. An inclusion
proof transports membership and bounds the subset's cardinality by the
containing set's cardinality. The checked negative example identifies
key one in the left operand.

Set difference and symmetric difference use the same pointwise
membership theorem as union and intersection. A key survives
difference when it is present only in the left operand. A key
survives symmetric difference when it is present in exactly one
operand. [The difference proofs](../math/finite-set-difference.elf)
show that difference is extensionally empty exactly for inclusion,
intersection is extensionally empty exactly for disjointness, and
symmetric difference is extensionally empty exactly for equivalent
operands. They also establish
`|A ∖ B| + |A ∩ B| = |A|` and
`|A △ B| + |A ∩ B| = |A ∪ B|`.

[Natural-list conversion](../math/list-to-finite-set.elf) folds the
existing set insertion operation over a list and normalizes the result.
Each natural key is either present in both the list and the resulting
set or absent from both, with witnesses on each side. The compact set
representation is unique. A duplicate-free input list has length equal
to its resulting set's cardinality. The examples check a list with a
repeated element and the cardinality of a duplicate-free list.
[The natural-list instance](../instances/natural-lists.elf.in) reuses
the generic list syntax, structural operations, and membership decision
templates.

[Canonical list bags](../math/list-to-finite-bag.elf) record exactly
the number of occurrences of each natural key. The proof transfers
occurrence counts across adjacent swaps and their compositions, so
permuted lists have equal compact bag representations.

[The permutation converse](../math/list-bag-permutation-converse.elf)
constructs an adjacent-swap permutation whenever two natural lists
have equal canonical bags. It moves one matching occurrence to the
front and cancels that insertion before recursing on the remaining
lists. The example reconstructs a permutation of two lists with a
repeated key.

[Stable natural-list deduplication](../math/natural-list-dedup.elf)
scans left to right and emits the first occurrence of each key.
Membership is preserved in both directions, the result is
duplicate-free, and a second pass keeps the result intact. Its
length equals the cardinality of the original list's compact set.
The checked example maps `[1, 0, 1, 2, 0]` to `[1, 0, 2]`.

[Generic association maps](../templates/association-map.gelf) use a
supplied key-equality decider and support arbitrary value types.
Lookup finds the first matching binding or returns an absence witness.
Insertion replaces a matching binding or adds a fresh key. Removal
deletes the matching binding or leaves an absent key unchanged. Both
writes preserve unique keys, make lookup at the written key match
the supplied option, and preserve lookups at all other keys.

Writes at distinct keys commute extensionally on unique-key maps:
the two write orders have the same lookup at every key. This includes
two insertions, two removals, or an insertion and a removal. The
checked natural-key, bit-value example inserts two keys in both orders.

[Left-biased union](../templates/association-union.gelf) takes each
key's left value if present and otherwise takes its right value. It
preserves unique keys when the right map has unique keys. Union is
associative on lookup results, with the empty map as identity on both
sides. [Key restriction](../templates/association-restrict.gelf) filters
bindings using a certified decidable predicate. An accepted key keeps
its original lookup result, a rejected key is absent, and a unique-key
input produces a unique-key output.

[Extensional map comparison](../templates/association-equality.gelf)
uses certified value equality as well as key equality. For unique-key
maps it returns mutual inclusion certificates, which give equal
lookup options at every query, or a concrete distinguishing key
with two unequal options. The distinguishing key refutes any
extensional equality certificate. The examples compare equal
bindings inserted in different orders and exhibit both a conflicting
value and a missing binding.

[Association-map domains](../templates/association-domain.gelf) list
keys in their stored order. A key is in the domain exactly when its
map lookup succeeds, and a unique-key map has a duplicate-free
domain. The domain length equals the binding count. Inserting a
fresh key adds one, removing a present key subtracts one, and
replacing a value or removing an absent key preserves the count.
For natural keys, the domain's compact finite set also has this
cardinality.

[Association-map comparison costs](../templates/association-cost.gelf)
count one key comparison for each inspected binding in the lookup or
write derivation. Empty lookups and writes compare no keys. Both
costs are bounded by the original map size, and a missing key makes
each cost exactly that size. The model counts calls to the key
comparator, independent of the comparator's internal running time.

[Union comparison costs](../templates/association-union-cost.gelf)
sum the comparisons of the actual writes in the union derivation.
For input binding counts `m` and `n`, the result has at most `m + n`
bindings and the cost is at most `m * (m + n)`. The checked example
unites disjoint maps of sizes two and one, making three comparisons
within the budget of six.
