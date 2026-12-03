# Stable sorting

The [insertion-sort template](../templates/stable-sort.gelf) sorts a
list of any specified element type given a comparison with two outcomes.
For a pair of elements (x,y), it supplies either a proof of (xle y)
or a proof that (x) is strictly greater than (y). The instance also
supplies weak-order transitivity and a proof that (x>y) implies
(yle x). These requirements are stated in the template header.
(xle y) places (x) immediately before (y). The other case puts
(y) first and inserts (x) into the tail.

Twelf checks totality of `sort-build` on every input list. This relation
returns both the result and a sorting derivation. The comparator
selects the insertion branch before the recursive call, so immediate
placement does not inspect any later elements. Twelf checks termination
of the comparison dispatch and insertion by mutual induction on the list.

- `sort-sorted` proves that each output element is weakly below every
  later element.
- `sort-permutes` proves that the input and output are related by
  adjacent swaps, preservation of a common head, and transitive
  composition.
- The [stability template](../templates/sort-stability.gelf) takes a
  decidable key membership test and a proof that two elements matching
  one key cannot be compared as strictly descending. `sort-key-build`
  constructs the subsequence at any key. `sort-stable` transports each
  input subsequence proof into an output subsequence proof with exactly
  the same list of elements, in the same order, including their payloads.
- If the comparison outcomes are exclusive, `sort-unique` proves that
  any two sorting derivations for the same input produce equal lists.
  If the key membership outcomes are exclusive, `sort-key-unique` makes
  each key projection functional. `sort-same-key-order` checks equality
  of independently constructed input and output projections.

The [tagged-entry instance](../instances/sorting.elf.in) orders by a
natural-number rank and carries a separate identity. Its checked query
sorts `[(1,1), (0,2), (1,0)]` into `[(0,2), (1,1), (1,0)]`. It
also constructs the sortedness, permutation, and stability witnesses,
retaining the rank-one identities in order `1, 0`.

## Comparison cost

The [cost template](../templates/sort-cost.gelf) counts one comparison
for each insertion step at a nonempty suffix. Twelf checks construction
of a count for every derivation, preservation of list length, and that
an insertion into a list of length (n) costs at most (n) comparisons.
`sort-count-bound` bounds the total by the triangular budget
(B(0)=0) and (B(n+1)=B(n)+n). The count measures element comparisons.
The time needed to compare two keys depends on the supplied comparator.
A checked query attains the budget of six comparisons on four
descending entries.

Generate the instance with Gelf and load its signature after
`math/nat.elf`. The generation prerequisites are `templates/list.gelf`,
`templates/stable-sort.gelf`, `templates/sort-stability.gelf`, and
`templates/sort-cost.gelf`.
