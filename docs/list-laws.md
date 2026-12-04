# Generic list membership, permutations, and folds

These templates reuse a supplied list signature and its append
relation. Their totality checks use closed lists and the stated
constructor and operation interfaces. The bit examples are expanded
by Gelf from `instances/list-laws.elf.in`. The resulting signature
loads after `build/lists.elf`.

`list-membership.gelf` represents membership by an occurrence.
Membership in either input of append lifts to the concatenation.
Membership in the concatenation yields a witness in one of the inputs.

`list-membership-decision.gelf` takes an element comparison that
returns syntactic equality or certified inequality. It computes
membership or certified absence and proves that absence and
membership contradict each other.

`list-permutation.gelf` represents a permutation by a finite
sequence of adjacent swaps. It checks reflexivity, symmetry,
transitivity, and preservation of membership in both directions.
A shared head or appended prefix preserves a permutation.
The template also proves that swapping the inputs of append
produces a permutation. Examples check positive and negative
membership and track a witness through singleton concatenation.
[Membership](../templates/list-membership.gelf) ·
[Membership decision](../templates/list-membership-decision.gelf) ·
[Permutations](../templates/list-permutation.gelf)

`list-fold.gelf` constructs left and right folds using a supplied
total accumulator step. The append laws compose folds of both inputs
and recover the intermediate state from a fold of their concatenation.
A bit-list accumulator that prepends each value reverses the input
when folded from the left and reproduces it when folded from the right.

`list-fold-permutation.gelf` adds a separate condition on the step.
When two consecutive actions can commute while preserving the same
initial and final state, a fold certificate in either direction can be
transported through any list permutation. A parity accumulator checks
this law while the order-sensitive accumulator illustrates the general
fold interface.
[Fold operations and append laws](../templates/list-fold.gelf) ·
[Folds with commuting actions](../templates/list-fold-permutation.gelf)

`list-filter.gelf` takes a total predicate decider with evidence for
both outcomes. It returns accepted and rejected lists, and a member
of either output has the corresponding predicate evidence and an
occurrence in the source. Each source occurrence is found in one
output. The template also gives an append law and proofs that the
accepted list can be accepted again in full and the rejected list
can be rejected again in full.

`list-filter-permutation.gelf` proves both outputs are subsequences
in source order, and that concatenating them gives a permutation
of the original list. The bit example retains both copies of one,
rejects the intervening zero, and checks occurrence preservation.
[Stable filtering](../templates/list-filter.gelf) ·
[Subsequences and occurrence preservation](../templates/list-filter-permutation.gelf)

[The combined partition certificate](../templates/list-partition-laws.gelf)
uses the same one-pass filter. It proves both outputs are subsequences
in the shared list deletion relation, that every accepted element passes
and every rejected element fails, and that the two lengths add to the
source length. Concatenating the accepted side before the rejected side
gives a permutation of the source. The bit example checks the partition
of `[1, 0, 1]` into `[1, 1]` and `[0]` with all these witnesses.

[Generic stable deduplication](../templates/list-dedup.gelf) uses the
supplied decidable equality and the generic membership decider. The
output is a duplicate-free subsequence with exactly the source
members. Its first-occurrence certificate checks every source position
against the complete earlier prefix. It keeps a position precisely
when its element has no earlier occurrence. A second pass preserves
the result. The bit instance checks empty input and `[1, 0, 1]` becoming
`[1, 0]`.

[Inclusive prefix scan](../templates/list-scan.gelf) uses the same step
relation as left fold. It records the seed at index zero and the final
state at the input length, for a trace of length one more than the input.
A scan gives the corresponding fold and every fold gives a scan with
the same final state. At each trace index, the state is the fold of a
prefix of that length. Splitting or joining scans at a concatenation
boundary records the shared state exactly once. The bit toggle example
checks `[1, 0, 1]` from seed zero, giving trace `[0, 1, 1, 0]`.

[Flattening](../templates/list-flatten.gelf) concatenates a list of
inner lists in order. The flattened length equals the sum of the
inner lengths. A flattened member comes from an inner list, and
each member of an inner list occurs in the flattening.
[The append laws](../templates/list-flatten-append.gelf) prove
distribution and reconstruct the two original flattenings from a
flattened outer concatenation. [Flat-map](../templates/list-flat-map.gelf)
uses the existing generic map to produce the inner lists, then
flattens them. The bit instance checks empty inner lists and an
expansion that replaces each one with two copies.

[Indexed list update](../templates/list-update.gelf) uses the generic
lookup decision. On success it preserves length, writes the replacement
at the requested index, and preserves successful lookups at every
other index in both directions. Out-of-range status is preserved
at every index. [The vector compatibility laws](../templates/vec-list-update.gelf)
translate successful updates both ways and identify out-of-range list
indices with indices at least as large as the corresponding vector
length. The natural-list example checks index one succeeding on a
two-element list and index two failing.

[Lexicographic comparison](../templates/list-lex.gelf) lifts a supplied
certified strict total element order. It returns a strict comparison
in one direction or equality. Strict lexicographic order is transitive,
irreflexive, and asymmetric. A proper prefix is smaller than the full
list, and adding or removing a common prefix preserves comparison.

[Shortlex comparison](../templates/list-shortlex.gelf) compares length
first and uses lexicographic comparison on ties. Its length decisions
agree with the numeric length witnesses. Shortlex is transitive,
irreflexive, and asymmetric, and adding a shared prefix or suffix
preserves strict shortlex order. The lexicographic suffix law applies
when the original lengths are equal. The natural-number examples
exercise comparisons where lexicographic order and shortlex differ,
including one where a shared suffix reverses lexicographic order.

[Filter fusion, map commutation, and fold simulation](list-fusion.md)
cover composition of the generic operations and stable interleaving.
