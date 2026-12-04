# Binary search tree maps

[The map template](../templates/bst-map.gelf) uses the generic binary tree
with key-value pairs at its nodes. A supplied certified total key
comparison chooses one child or the root. Lookups return the same option
type as the association-list library. Insertion replaces the root value at
a matching key and otherwise recurses into one child, creating a singleton
at an empty leaf.

`bst-ordered` records strict lower and upper bounds for each subtree. At a
node, the left child inherits the lower bound and receives the node's key as
its upper bound. The right child receives the key as its lower bound and
inherits the upper bound. `bst-insert-ordered` preserves this invariant for
an insertion key that satisfies the outer bounds. At the root both outer
bounds are absent, so every key is eligible.

[The lookup laws](../templates/bst-map-laws.gelf) use transitivity and
irreflexivity of the strict comparison to establish the following.

- `bst-lookup-unique` equates the entire optional value returned by any two
  lookup derivations at the same key.
- `bst-insert-hit` returns the inserted value at the written key.
  `bst-insert-frame` preserves the previous option at any certified
  distinct key.
- `bst-binding-bounds` checks that every structural binding respects both
  outer bounds, including bindings below the root.
- `bst-find-binding` finds every structural binding in an ordered tree.
  Conversely, `bst-lookup-binding` recovers a structural binding from any
  successful lookup. `bst-miss-no-binding` rules out a structural binding
  at a key whose lookup in an ordered tree returned absence.

[The association-map bridge](../templates/bst-association.gelf) builds both
representations from the same history of insertions starting from empty.
`bst-assoc-invariants` proves that the tree is ordered and the list has
unique keys. `bst-assoc-read` supplies a common lookup option for every
query against the two resulting maps. The agreement covers replacements,
other keys, and absence.

The illustrative instance uses natural keys and bit values. Its checked
query inserts on both sides of the root, replaces a child binding, and
checks agreement at the updated key, an untouched key, and a missing key.

Generate `build/bst-maps.elf` from `instances/bst-maps.elf.in`. Load it
after `build/list-order.elf` and `build/association-map.elf`. The instance
expands the pair and tree templates before the map and its laws.

## Deletion and optional writes

[Deletion](../templates/bst-delete.gelf) follows the comparison at each
node. Removing a matching root returns the left subtree if the right
subtree is empty. Otherwise it extracts the leftmost binding of the right
subtree and uses that binding as the new root. `bst-extract-min-ordered`
keeps the extracted key within the original bounds and gives the residual
tree a strict lower bound at that key. `bst-delete-ordered` preserves the
tree's original bounds, even when the requested key was absent.

`bst-delete-miss` returns absence at the deleted key. The
[deletion laws](../templates/bst-delete-laws.gelf) show that every remaining
binding originated in the input and that every binding at a distinct key
survives unchanged. `bst-delete-frame` therefore preserves the full
lookup option at each certified distinct key, including absence.

[Shared write histories](../templates/bst-association-writes.gelf) extend
the insertion-only bridge. A write of a value inserts or replaces a
binding, and a write of absence removes one. `bst-assoc-writes-read`
proves that the ordered tree and unique-key association list agree at
every key after any shared history of these writes. The checked example
removes a root with a nontrivial successor extraction, a leaf and an
already absent key.

Build `build/bst-delete.elf` from `instances/bst-delete.elf.in` and load it
after `build/bst-maps.elf`.

## Rotations

[The rotation template](../templates/bst-rotation.gelf) relates a left or
right rotation at the root or at any descendant position.
`bst-rotate-reverse` reverses it at the same position.
`bst-rotate-ordered` maintains the same outer ordering bounds.
`bst-rotate-inorder` transports the traversal proof with exactly the same
list of key-value pairs. `bst-rotate-lookup` transports each lookup option,
including absence, when the original tree is ordered. These properties
apply to the local operations used by balancing algorithms.

Build `build/bst-rotation.elf` from `instances/bst-rotation.elf.in`, which
instantiates inorder traversal and list append for the binding pair.
Load it after `build/bst-maps.elf`. The checked example rotates a
right spine to a tree rooted at its middle key and preserves the inorder
list and a successful lookup.

## AVL insertion

[The AVL invariant](../templates/bst-avl.gelf) indexes each balanced
tree by its ordinary structural height. At each node the two child
heights agree or differ by one. `bst-avl-height` converts the invariant
to the generic tree height judgment.

`bst-avl-balance-left` and `bst-avl-balance-right` handle a two-level
difference between two already balanced children. Each chooses one
rotation or a double rotation through the heavier child's middle subtree.
Both return a balanced result and an explicit sequence of the checked
rotations. The sequence transports ordering, the exact inorder list,
structural membership in both directions, and every lookup result of the
intermediate tree.

[AVL insertion](../templates/bst-avl-insert.gelf) uses the supplied total
key comparison. It either replaces the root value or inserts into a
child and rebuilds the parent. `bst-avl-insert-build` is total on balanced
inputs. It returns a balanced result and a witness that the new height is
equal to the old height or exactly one greater. Its
[lookup laws](../templates/bst-avl-insert-laws.gelf) prove that insertion
within the old key bounds preserves ordering, sets the written key to
the supplied value, and preserves the whole lookup option at every
certified distinct key.

The natural-key bit-map example checks the two single and two double
rotation cases by four insertion orders. Each yields the same balanced
tree of height two. The example then replaces its middle binding without
changing its height. Build `build/bst-avl.elf` from
`instances/bst-avl.elf.in` and load it after `build/bst-rotation.elf`
and the natural maximum arithmetic.

## AVL deletion

[The shrink judgment](../templates/bst-avl-shrink.gelf) certifies that an
AVL subtree either retains its height or loses one level. The rebuild
judgments use the original child heights and the changed child's shrink
witness. A two-level gap is handled by the existing one- or two-rotation
rebalance. In particular, if the heavier child has two equal-height
children, the single rotation preserves the parent's original height.

[AVL deletion and extract-min](../templates/bst-avl-delete.gelf) are total
on balanced input, with a nonempty tree required for extraction. Both
return a balanced residual tree and an exact shrink witness. Root
removal uses the minimum binding of its right subtree when present.
Otherwise it returns the left child.

[The deletion laws](../templates/bst-avl-delete-laws.gelf) show that AVL
deletion factors through ordinary BST deletion and a certified sequence
of rotations. The extract-min simulation also preserves the exact
extracted binding. Consequently the AVL residual tree retains the
original ordering bounds for deletion, and gains the extracted key as
a strict lower bound for extract-min. Lookup is absent at the deleted
key and unchanged at every distinct key. The simulation also lets
callers transport the exact inorder list of the ordinary deletion
result to the AVL result.

The checked examples exercise a double rotation that lowers the height,
a single rotation that keeps the height when the heavier child's
children are equal in height, extract-min followed by rebalancing, and
deletion of an internal root by its successor. The repeat deletion of an
absent key retains the height.

Build `build/bst-avl-delete.elf` from `instances/bst-avl-delete.elf.in`
and load it after the ordinary deletion and AVL insertion signatures.

## AVL lookup complexity

[Comparison counts](../templates/bst-avl-cost.gelf) are indexed by the
actual lookup derivation. Entering a node costs one key comparison and
entering an empty child costs zero. `bst-lookup-compare-unique` proves
the count is unique for the derivation. `bst-avl-lookup-counted`
returns the exact count, the lookup evidence, and the bound by the
certified height. This counts key comparisons as units, independently
of the supplied comparator's internal cost.

[The size lower bound](../templates/bst-avl-size-bound.gelf) shows that
an AVL tree with height at least (d) has at least
(2^{\lfloor d/2\rfloor}-1) nodes. The proof decreases the threshold by
two and uses both child subtrees. `bst-avl-size-exponential` specializes
this to the exact height and produces the existing checked floor-half
and power-of-two witnesses.

[The logarithmic bound](../templates/bst-avl-log-bound.gelf) uses the
existing ceiling logarithm. For a tree with `n` nodes,
`bst-avl-lookup-log` produces the exact comparison count together with
the bound (2\lceil\log_2(n+1)\rceil+1). The instance checks root and
child hits, a miss in a nonempty tree, and the empty-tree zero count.

Build `build/bst-avl-complexity.elf` after the AVL template. Load it
after natural-order arithmetic, floor halving and the merge-sort
arithmetic that defines powers of two and ceiling logarithms.

## AVL update costs

[Update costs](../templates/bst-avl-update-cost.gelf) are indexed by
the actual insertion, deletion, or extract-min derivation. Insertion
counts one comparison per visited nonempty node and each recorded
rotation. Deletion counts comparisons, additional node visits during
successor extraction, and rotations separately. Extract-min follows
left-child pointers and records visits and rotations. The count
uniqueness theorems say that each fixed operation derivation has a
single exact tuple of counts.

[The update bounds](../templates/bst-avl-update-bounds.gelf) show that
insertion's comparison count and deletion's sum of comparisons and
successor visits are each at most the original AVL height. Both are
therefore at most (2\lceil\log_2(n+1)\rceil+1) for an original tree
with `n` nodes. The rotation numbers are exact counts of the supplied
rotation sequences. Each contextual rotation counts as one primitive
turn at its recorded position.

The checked examples count a double-rotation insertion and deletion,
root replacement, root deletion by successor, and a rotation during
extract-min. Build `build/bst-avl-update-cost.elf` and load it after
`build/bst-avl-delete.elf` and `build/bst-avl-complexity.elf`.

## AVL rotation budgets

[Local rotation budgets](../templates/bst-avl-local-budget.gelf) inspect
the actual balance and rebuild derivations. Each rebuilding ancestor
records zero, one or two primitive rotations. The checked builders keep
their existing signatures and produce the evidence used by these bounds.

[The insertion theorem](../templates/bst-avl-insert-rotation-bound.gelf)
proves at most two rotations in the entire update, independently of
height. Its invariant says that a height increase carries zero rotations
and, apart from the creation of a new leaf, the resulting root has
children of different heights. A growing child can therefore trigger a
repair at its parent only in a case whose rotation restores the old
height. Above that repair the tree can be rebuilt without further
rotations.

[The deletion theorem](../templates/bst-avl-delete-rotation-bound.gelf)
bounds rotations by twice the sum of search comparisons and successor
visits. This also bounds the exact rotation count by twice
the original height. The proof includes the rotations inside extracting
the successor.

The `bst-avl-insert-builder-budget` and `bst-avl-delete-builder-budget`
entry points compute the exact costs and prove the bounds from a supplied
builder derivation. The closed examples use `%solve` to obtain actual
builder evidence for a double-rotation insertion and for a
height-preserving single-rotation deletion.

Build `build/bst-avl-rotation-budget.elf` and load it after
`build/bst-avl-update-cost.elf`.

## Order statistics

[Selection and rank](../templates/bst-order-statistics.gelf) take an exact
tree-size derivation. Its child counts let selection descend to the left
subtree, return the root, or subtract the size of the left subtree and
the root position before descending right. Indices start at zero.
`bst-select-build` is total on in-range indices. `bst-select-query`
also accepts an arbitrary natural index and returns a proof of
out-of-range when that index is at least the size.

The [selection laws](../templates/bst-order-statistic-laws.gelf) prove
that selection and indexed lookup in an inorder traversal agree in
both directions and determine the same complete key-value pair.
Selecting and then ranking the selected key in an ordered tree gives
the original index. Ranking a present key and then selecting gives its
original binding. Rank also returns the same option as ordinary key
lookup.

[The rank count](../templates/bst-rank-count.gelf) independently counts
all nodes whose keys are strictly below the queried key. On ordered
trees the count equals the path-based rank, including the insertion
rank of an absent key. The rank is unique and never exceeds the node
count. A present binding's rank is strictly within range by the
selection laws.

The checks use an AVL tree with keys 0, 2, and 4. They verify root and
right-subtree selection, an absent key in a gap, an absent key above
the maximum, and rejection of an index equal to the tree size.
Build `build/bst-order-statistics.elf` from the corresponding instance
and load it after `build/bst-avl-complexity.elf`. The instance also
reuses the ordinary deletion template's interval weakening lemma.

## Interval counts and order-statistic search costs

[Interval counting](../templates/bst-interval-count.gelf) uses
nondecreasing endpoints and the half-open convention `[lo, hi)`.
`bst-rank-interval` takes the two rank proofs and constructs a
structural count of the keys in the interval, with
`rank(lo) + count = rank(hi)`. The structural count treats the
lower endpoint as included and the upper endpoint as excluded.
`bst-rank-interval-exact` proves the same equation for any supplied
valid structural count. The rank monotonicity theorem follows.
`bst-interval-build` supplies both ranks and the count from the
measured ordered tree. Endpoint keys may be absent.

[Search costs](../templates/bst-order-statistic-cost.gelf) are
indexed by the actual traversal derivation. Rank counts one key
comparison at every visited node. Selection counts one visit at
each node where the index position is inspected. Both counts are
unique for their derivations and bounded by the input AVL height.
The sum for the two endpoint rank searches is at most twice that
height. The bound covers the searches themselves. Constructing the
full structural interval certificate uses a separate traversal.

The example checks equal endpoints, two absent endpoints, and the
exclusion of a present upper endpoint. It also checks exact search
counts for an absent-key rank and a successful selection.
Build `build/bst-interval.elf` and load it after
`build/bst-order-statistics.elf` and `math/vandermonde-sum.elf`.

## Half-open range reporting

[Range reporting](../templates/bst-range.gelf) takes nondecreasing
endpoints, an ordered tree and its size certificate. `bst-range-build`
computes the endpoint ranks and selects each successive index between
them. `bst-range-report-slice` certifies an inorder decomposition into
prefix, report and suffix. The prefix length is the lower rank, and the
report length is the difference between the endpoint ranks.

[Membership](../templates/bst-range-membership.gelf) characterizes the
pairs in the report. `bst-range-member-sound` produces the original
tree binding and proof that the key is in `[lo, hi)`.
`bst-range-member-complete` puts every such binding in the report,
using the ordered-tree, size and inorder certificates. The proofs use
the strict rank inequality for a present key followed by a strictly
greater key. The upper endpoint may be absent.

Reporting uses repeated selection, and the builder constructs the
structural interval count certificate. The example checks an excluded
present upper endpoint, two absent endpoints, and an empty report for
equal endpoints. Build `build/bst-range.elf` and load it after
`build/bst-interval.elf`.

## Pruned range reporting

[Pruned reporting](../templates/bst-range-pruned.gelf) visits only the
right child of a root below the lower endpoint and only the left child
of a root at or above the upper endpoint. At a root in the range, it
joins the left report, the root binding and the right report in that
order. Its witness counts the nonempty nodes visited. The builder uses
key comparison and the tree alone.

The [membership proofs](../templates/bst-range-pruned-laws.gelf) show
that on an ordered tree the traversal returns every binding in the
half-open interval, with its original value. The
[equality theorem](../templates/bst-range-pruned-equality.gelf)
`bst-pruned-range-agrees` uses the measured, ordered input and an inorder
witness to show that both algorithms return the identical list.
Strict key order and the two membership implications give the list
equality.

The [visit bounds](../templates/bst-range-pruned-cost.gelf) show that
the reported list length is at most the visited node count, which is at
most the structural tree size. Both inequalities use the visit count
recorded by the actual pruning derivation.

The [height bound](../templates/bst-range-pruned-fringe.gelf)
`bst-pruned-range-height-bound` gives at most `k + 2h` visited nodes
for an ordered tree of height `h` reporting `k` bindings. It accounts
separately for emitted bindings, nodes below the range, and nodes
at or above the upper endpoint. Each of the two excluded counts is
at most the height. This is a bound on visits to nonempty nodes.
The cost of concatenating output lists is outside that count.

The example checks that the report for `[3,5)` on the three-key tree
visits exactly two nodes and agrees with indexed selection. For
`[1,4)` it checks one visit in each excluded fringe and one emitted
binding. Build
`build/bst-range-pruned.elf` and load it after `build/bst-range.elf`.

## Maintained subtree sizes

[Cached AVL maps](../templates/bst-avl-cache.gelf) attach a size to
every nonempty node. A cache view identifies the underlying tree and
carries its exact structural size proof. Every node's count is one
plus the two child counts. The initial annotation traverses a bare tree
once. Reading the root of a validated cache exposes its count directly.

[Cached updates](../templates/bst-avl-cache-update.gelf) reuse the
checked AVL insertion and deletion derivations, including successor
extraction and rotations. The replay shares untouched child caches.
It sums child counts when rebuilding a node, and a root value
replacement reuses the existing size proof. Both operations return an
exact view and the new AVL balance witness. The original AVL update
proof supplies the corresponding map semantics and ordering laws.

[Cached rank and select](../templates/bst-avl-cache-query.gelf) use
the retained size proof directly. Rank returns the corresponding
lookup option and its exact key-comparison count. Selection returns the
binding at an in-range index and its exact node-visit count. Both
counts are bounded by AVL height. The bounds count comparisons or
visits. Arithmetic on Peano counts is outside those measures.

The examples insert keys in orders that trigger single and double
rotations, replace a value, delete a root by extracting its successor,
and run rank and select on the result. Load
`build/bst-avl-cached.elf` after `build/bst-avl-delete.elf` and
`build/bst-interval.elf`.

[Primitive-cost cached queries](../templates/bst-avl-cache-run.gelf)
also count numeric work. Rank pays one unit per key comparison, one
for reading the left-subtree size on an equal or greater comparison,
and one for adding the left-size offset on a right descent. Selection
pays one unit for reading the left size and one for comparing the
index with it, plus one offset subtraction on a right descent.
`bst-cache-rank-time` and `bst-cache-select-time` bound the exact
total by three times the AVL height.

The [cost witnesses](../templates/bst-avl-cache-cost.gelf) follow the
rank or selection derivation and record the actual cache reads.
The model charges each cache read, comparison, or offset adjustment
as one primitive. Interpreting the numeric operations as Peano
recursions and constructing proof certificates have their own costs.
The examples check exact totals for successful right descents and an
absent-key rank that reaches the full height budget.

[Raw cache validation](../templates/bst-avl-cache-validate.gelf)
checks a cache supplied without size proofs. Erasure keeps the tree
shape, keys, and values. `bst-cache-rebuild` annotates that erasure with
exact structural sizes, and the round-trip theorem proves that this
leaves an already valid cache identical. `bst-cache-certify` either
produces an exact view of the supplied cache or reports a mismatched
node and a certified repair. The rejection theorem rules out all
exact views of a rejected cache. The example checks a wrong child
count beneath a root whose stored count is correct.

[Full raw AVL validation](../templates/bst-avl-validate-cached.gelf)
also checks strict key order within optional outer bounds and AVL
balance. A successful result includes the exact sizes, order proof
and balanced height; it can be passed directly to cached selection or
updates. Failure locates a wrong size, an inherited key bound
violation, or a subtree whose child heights differ by at least two.
Each failure rules out a valid ordered AVL view of the raw tree
under those bounds. Examples exercise successful validation and all
three rejection cases.

## Cached AVL interval queries

[Cached interval counting](../templates/bst-avl-cache-interval.gelf)
runs two cached ranks and subtracts the lower rank from the upper
rank. The endpoint operation budget is `6h + 1`, allowing up to
`3h` abstract operations for each rank and one for subtraction.
The raw arithmetic saturates at zero. For nondecreasing endpoints on
an ordered tree, `bst-cache-interval-exact` shows that the ranks
are in order and the computed width is the exact interval count.
Constructing the structural correctness certificate is separate from
running the endpoint arithmetic.

[Cached range reporting](../templates/bst-avl-cache-report.gelf)
combines the cached interval query with the pruned traversal.
`bst-cache-range-exact` proves that the list has the computed length
and satisfies the exact consecutive-selection specification, so the
inorder slice theorem applies unchanged. `bst-cache-range-agrees`
compares the pruned result with any supplied selection-based report.
The report exposes separate budgets for the endpoint primitives and
the pruned traversal's nonempty node visits. The latter is bounded by
`k + 2h` for an exact report of length `k`. These budgets do not
charge for copying list cells during concatenation.

The examples cover two absent endpoints and an equal-endpoint empty
report. Load `build/bst-avl-cache-range.elf` after
`build/bst-avl-cached.elf` and `build/bst-range-pruned.elf`.

## Split at a key

[BST splitting](../templates/bst-split.gelf) follows the pivot search
path and returns a lower tree, the optional pivot value, and an
upper tree. On an ordered input with the pivot within the external
bounds, both output trees retain their original outer bound and
are strictly separated by the pivot. The pivot option agrees with
lookup in the original tree. Starting with unbounded endpoints
allows any pivot. The theorem certifies BST order. Split may
change balance even on an AVL input.

The [partition proofs](../templates/bst-split-membership.gelf) show
that every returned binding came from the original tree and every
binding strictly on a side is retained on that side. Lookups strictly
below or above the pivot agree with the original tree in the
corresponding partition, including misses. The
[inorder theorem](../templates/bst-split-inorder.gelf) identifies the
original inorder list as the lower inorder list, the optional pivot
binding, and the upper inorder list. The size equation counts that
pivot exactly when it is present.

The examples split the tree with keys 0, 2, and 4 at a present pivot
and a missing pivot. Load `build/bst-split.elf` after
`build/bst-delete.elf` and `build/bst-range.elf`.

[Rejoining](../templates/bst-split-rejoin.gelf) places a present
pivot at the root. When the pivot is absent, it grafts the upper
tree onto the right spine of the lower tree. The rejoined tree
preserves the original strict ordering bounds and the exact inorder
list. [The lookup theorem](../templates/bst-split-rejoin-lookup.gelf)
therefore preserves every result, including absence at a missing
pivot. A rejoin can change the tree shape and its balance.

## Height-directed AVL join

[AVL join](../templates/bst-avl-join.gelf) combines two balanced
trees around a supplied pivot binding. If the input heights differ
by at most one, the pivot becomes the root. Otherwise the join
descends the inner spine of the taller tree and rebuilds that
ancestor with the checked AVL rebalancing rules. A height-gap lemma
shows that the shorter input is no taller than either child of the
taller input. This lets the recursion supply the one-level growth
certificate that rebalancing needs.

The result height is the maximum of the two input heights or one
more. The [join laws](../templates/bst-avl-join-laws.gelf) preserve
strict order under the original outer bounds whenever the inputs
are separated by the pivot. The result has the exact lower inorder
list followed by the pivot binding and the upper inorder list.
Every binding is preserved in both directions, and pointwise lookup
agrees with a tree formed directly at the pivot, including misses.

The examples exercise a height-increasing join and a join that needs
a double rotation. Load `build/bst-avl-join.elf` after
`build/bst-avl-cached.elf` and `build/bst-split.elf`.

## Balanced AVL split

[AVL splitting](../templates/bst-avl-split.gelf) descends the pivot's
search path and uses height-directed join to rebuild the affected
partition at each ancestor. Both result trees are balanced, and
neither exceeds the input height. Strict key order is preserved on
each side of the pivot. The optional binding is exactly the lookup of
that pivot in the original map.

The [inorder and lookup proofs](../templates/bst-avl-split-inorder.gelf)
show that the ordinary and balanced splits have the same inorder
lists on both sides. The lower list, optional pivot binding, and upper
list give the exact original inorder sequence. Binding membership
and lookup results are preserved on the appropriate side, including
misses. The partition sizes sum to the original size after adding
one exactly when the pivot is present.

The examples check the join needed when removing the minimum from a
four-key tree and verify both a hit and a miss after splitting at an
absent pivot. Load `build/bst-avl-split.elf` after
`build/bst-avl-join.elf`.

## Left-biased AVL union

[AVL union](../templates/bst-avl-union.gelf) uses the left root as
pivot and splits the right map around that key. It recursively
unites the corresponding lower and upper partitions, then joins
them using the left root binding. An empty input returns the
other input. The builder returns an AVL tree, and both inputs
ordered under the same outer bounds give a result ordered under
those bounds.

The [lookup theorem](../templates/bst-avl-union-lookup.gelf) uses
the same option-choice specification as association-list union.
A left hit supplies the value. A left miss gives the right
lookup result, which may also be absent. The examples check
conflicting values at two keys, a key exclusive to each input,
and a key missing from both. Load `build/bst-avl-union.elf` after
`build/bst-avl-split.elf` and `build/association-map-operations.elf`.

## AVL intersection and difference

[AVL set operations](../templates/bst-avl-setops.gelf) follow the
left map's shape and split the right map at each left root.
Intersection keeps the left binding exactly when the right map
contains the key. Difference keeps it exactly when the right map
omits the key. Both operations preserve AVL balance and strict
order under the original outer bounds.

When an operation discards the pivot, it uses [balanced
concatenation](../templates/bst-avl-concat.gelf). With two nonempty
partitions, concatenation extracts the upper tree's minimum and
uses it as the pivot for height-directed join. Its inorder sequence
is the concatenation of the two original sequences, and its
[lookup theorem](../templates/bst-avl-concat-lookup.gelf) preserves
each input binding of the separated trees.

The [operation lookup law](../templates/bst-avl-setops-lookup.gelf)
specifies the exact optional value, so discarded, missing, and
conflicting keys are covered. The examples exercise retention and
removal at the root, concatenation of two nonempty partitions, and
empty-right cases. Load `build/bst-avl-setops.elf` after
`build/bst-avl-union.elf`.

## AVL map algebra

[Lookup-level algebra](../templates/bst-avl-algebra.gelf) proves these
identities for maps ordered under the same outer bounds. Equality
means identical optional values at every query.

- Left-biased union is associative.
- `A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C)`, with values from `A`.
- `A \ (B ∪ C) = (A \ B) \ C`.
- `(A ∩ B) ∪ (A \ B) = A`.

The proofs use the exact lookup laws and
[optional-value algebra](../templates/bst-avl-option-algebra.gelf).
The examples build the maps on both sides and check the values at
conflicting keys and a missing key. Load `build/bst-avl-algebra.elf`
after `build/bst-avl-setops.elf`.

## AVL join and split costs

[Join accounting](../templates/bst-avl-join-cost.gelf) takes the
checked builder execution and counts each descent along an inner
spine. The terminal join at the pivot is an additional height
comparison. Each recorded rotation counts once, so a double
rotation counts twice. The descent count is at most the absolute
difference of the input heights, and the rotation count is at most
twice the descent count.

[Split accounting](../templates/bst-avl-split-cost.gelf) counts one
key comparison per visited input node and one height comparison per
join descent or terminal join. It also counts each rotation in
the rebuilding joins. Each join's descents are charged to the
height increase of the partition it rebuilds. The charges telescope
separately along the two result partitions. For input height `h`,
the sum of join descents is at most `2h`. The combined key and
height comparisons and the rotation count are each at most `4h`.
With `n` input nodes each of these last two counts is at most
`8 ceil(log2(n+1)) + 4`.

The metric treats comparisons as abstract operations. Constructing
Twelf proofs and computing arithmetic on Peano numbers have their own
costs. The examples read the actual builder proofs and certify two
rotations in both a join and a split. Load
`build/bst-avl-spine-cost.elf` after
`build/bst-avl-rotation-budget.elf` and `build/bst-avl-split.elf`.

## Cached AVL join and split

[Cached join and split](../templates/bst-avl-cache-join-split.gelf)
run the existing balanced builders and replay their derivations on
validated caches. A join reuses the untouched children and rebuilds
the pivot, affected ancestors, and rotated nodes. A split reuses the
cached children at the pivot and maintains the partition caches
through its rebuilding joins. The output views carry exact sizes at
every node and remain usable by cached rank and selection. The
existing builder height bounds hold for the erased results.

The [count and lookup laws](../templates/bst-avl-cache-join-split-laws.gelf)
give the input sum plus one for a join. In a split the two partition
counts sum to the original count after adding one exactly when the
pivot was present. The laws also expose the strict ordering bounds,
the pivot lookup, and exact side lookup preservation. The examples
exercise a double rotation in a join and a split, use cached rank or
selection afterward, and check the count and lookup at an absent
pivot. Load `build/bst-avl-cache-join-split.elf` after
`build/bst-avl-union.elf`.

## Cached ordinal AVL split

[Ordinal splitting](../templates/bst-avl-ordinal-split.gelf)
takes a cut `i` from zero through the cached size. It uses the
stored left size to select one child and adjusts the ordinal on
right descents. Cached join rebuilds the other partition at each
ancestor. Both outputs are balanced and have exact subtree caches,
and neither exceeds the input height.

The [inorder theorem](../templates/bst-avl-ordinal-split-laws.gelf)
identifies the exact first `i` bindings and remaining suffix.
The strict ordering bounds are preserved, the first cached count
equals `i`, and the two counts sum to the original count. The
examples cover cuts at zero, in the interior, and at the full size.

The [cost theorem](../templates/bst-avl-ordinal-split-cost.gelf)
reads the checked execution. Each positive-cut search node accounts
for one cached size read, one ordinal classification, and one
rebuilding join. For input height `h`, there are at most `h`
such search nodes and at most `2h` join descents. Reusing the
split height charges bounds the combined ordinal classifications
and join height comparisons by `4h` and bounds individual rotations
by `4h` separately. The earlier AVL logarithmic budget applies to
both counts. The size reads have their own bound of `h`.
The metric treats ordinal classification as an abstract operation
including its local offset calculation. An example checks the exact
work for a split with a double rotation. Load
`build/bst-avl-ordinal-split.elf` after
`build/bst-avl-cache-join-split.elf` and
`build/bst-avl-spine-cost.elf`.

## Cached ordinal AVL slices

[Ordinal slicing](../templates/bst-avl-ordinal-slice.gelf) takes two
cuts with `0 ≤ lo ≤ hi ≤ size`. It splits at `hi` and then splits
that prefix at `lo`. It returns three ordered AVL trees, each with
an exact cache and height at most that of the input.

The [slice laws](../templates/bst-avl-ordinal-slice-laws.gelf) show
that the three inorder lists reconstruct the original inorder
sequence. Their cached sizes are `lo`, `hi - lo`, and
`size - hi`. The middle list satisfies the same exact inorder
slice relation used for range reporting. The examples check an
interior slice, an empty slice, and the full slice.

The [cost laws](../templates/bst-avl-ordinal-slice-cost.gelf) count
both actual split executions. For input height `h`, there are at
most `2h` cached size reads, `4h` join descents, and `8h` each of
decisions and rotations. The sum of reads, decisions and rotations
is at most `18h`, or `36 ceil(log2(n+1)) + 18` for `n` bindings.
The decision metric includes ordinal classifications and join height
comparisons. Join descents are already represented by those height
comparisons. Arithmetic on Peano numbers and construction of proof
certificates, including the bound for the second cut, have separate
costs.

The four-key cost example verifies four reads, one join descent, nine
decisions and two rotations. Load `build/bst-avl-ordinal-slice.elf`
after `build/bst-avl-ordinal-split.elf`.

## Cached AVL sequence splice

[Cached concatenation](../templates/bst-avl-cache-concat.gelf)
replays balanced concatenation with exact subtree caches. The
operation reuses either operand when the other is empty. With two
nonempty inputs it replays the extraction and join, and the output
inorder list and size are the exact concatenation and sum.

[Sequence splice](../templates/bst-avl-splice.gelf) takes ordinal
cuts `lo ≤ hi ≤ size` and a cached replacement tree. It slices the
original sequence and concatenates its prefix, the replacement, and
its suffix. The result is AVL-balanced with an exact size cache.
Its inorder list satisfies the generic list segment replacement
relation with width `hi - lo`. The size law equates result size plus
removed width to original size plus replacement size.

These are ordinal sequence operations. They allow duplicate and
out-of-order keys. The examples replace, insert, or delete a binding
and check the final inorder values and counts. Load
`build/bst-avl-splice.elf` after `build/bst-avl-ordinal-slice.elf`
and `build/bst-avl-setops.elf`.

## Cached sequence reversal

[Cached reversal](../templates/bst-avl-cache-reverse.gelf) mirrors
a validated AVL sequence. It swaps the children at every node and
keeps their exact stored sizes and balanced heights. The result
inorder list is the reverse of the input list. Reversing twice
recovers the identical cached tree. This is an ordinal sequence
operation and can reverse the key order of a map.

The asymmetric example checks the reversed values, selection at
index zero, and the cache round trip. Load `build/bst-avl-reverse.elf`
after `build/bst-avl-ordinal-split.elf`.

## Cached sequence rotation

[Cached rotation](../templates/bst-avl-cache-rotate.gelf) splits at
an ordinal from zero through the input size, then concatenates the
suffix before the prefix. The result is AVL-balanced, preserves
the exact size, and has the corresponding rotated inorder list.

The [rotation laws](../templates/bst-avl-cache-rotate-laws.gelf)
show that two cached rotations with complementary cuts recover the
original inorder sequence. The list composition lemmas give the
sum of the two cuts before wrapping and the sum minus the source
length after wrapping. Both composition lemmas construct the
rotations from an explicit decomposition into three blocks.
Examples check a cached round trip and both composition formulas.
Load `build/bst-avl-rotate.elf` after `build/bst-avl-splice.elf`
and `build/bst-avl-ordinal-slice.elf`.

## Cached indexed sequence update

[Indexed update](../templates/bst-avl-index-update.gelf) replaces
the binding at an in-range ordinal. It selects the old binding and
replays that same path while sharing the untouched children. It
retains the shape, AVL height, and exact stored sizes. Selection
visits at most `h` nodes for height `h`. The replay uses that path
again, so the search and replay together visit at most `2h` nodes.

The [update laws](../templates/bst-avl-index-update-laws.gelf)
identify the exact indexed list update in inorder. Selecting the
updated index gives the replacement, and selecting any distinct
index gives the same binding in either direction. This is an
ordinal sequence operation. A replacement key may change key order.
Load `build/bst-avl-index-update.elf` after the cached AVL and
order-statistics signatures.

## Cached ordinal range reversal

[Range reversal](../templates/bst-avl-range-reverse.gelf) slices a
cached sequence at two ordinals, mirrors the middle tree, and
concatenates the prefix, mirrored tree, and suffix. The result
remains AVL-balanced with exact caches and the same total size.
The inorder specification reverses exactly the middle bindings
and preserves the prefix and suffix. The operation is defined
for arbitrary sequences of bindings.

The [inverse theorem](../templates/bst-avl-range-reverse-inverse.gelf)
proves that two applications at identical bounds restore the
original inorder sequence. The example reverses the last two
bindings of a three-key tree and checks the restored sequence.
Load `build/bst-avl-range-reverse.elf` after the AVL splice, reversal,
and rotation signatures.

## Cached ordinal segment move

[Segment move](../templates/bst-avl-move.gelf) removes `[lo, hi)`
and inserts the segment at an ordinal in the remaining sequence.
It uses cached slicing, ordinal split, and balanced concatenation.
The result is balanced and keeps exact cached sizes. Its total size
equals the original size.

The inorder theorem certifies that the remainder is exactly the
old prefix followed by the old suffix. The result inserts the
unchanged segment at the requested cut in that remainder. This
preserves the order within both the moved segment and all other
bindings. The examples move the middle binding of a three-key tree
to the start, end, and its original position. Load
`build/bst-avl-move.elf` after the range-reversal signature.

## Mapping cached AVL sequences

[Sequence map](../templates/bst-avl-sequence-map.gelf) applies a
supplied total binding relation at each node. It preserves the
exact shape, stored size at every node, and AVL height. Its
inorder traversal agrees with the generic list map using the
same element derivations. This is a sequence operation, so the
mapping may change key order.

The example flips the values in an asymmetric four-binding tree
and checks the resulting list and retained cached layout. Load
`build/bst-avl-sequence-map.elf` after the ordinal split signature.

## Stable cached AVL filtering and partition

[Cached partition](../templates/bst-avl-sequence-filter.gelf)
decides each binding once. It puts the binding into the accepted
or rejected output with cached join, and combines the other two
child outputs by balanced concatenation. Both outputs retain AVL
balance and exact cached sizes. The accepted result is the filter.

The [inorder laws](../templates/bst-avl-sequence-filter-laws.gelf)
identify the two inorder lists with generic stable list partition.
Each projection preserves its bindings' relative order, and the
two cached counts sum to the original count. The example filters
by bit value and checks the exact order and count on each side.
Load `build/bst-avl-sequence-filter.elf` after the cached splice
and ordinal slice signatures.

## Exact cached AVL sequence zip

[Sequence zip](../templates/bst-avl-sequence-zip.gelf) pairs
equal-count cached inputs by inorder position and combines each
pair with a supplied total binding relation. It retains the
left input's shape, AVL height, and stored count at every node.
The right input may have a different shape. The output inorder
list has an exact zip witness using the supplied relation.

[Inorder fill](../templates/bst-avl-sequence-fill.gelf) is also
available separately. It consumes exactly the number of stream
bindings needed for a cached shape and returns the unused tail.
The examples zip an asymmetric tree with its mirror and zip two
empty trees. Load `build/bst-avl-sequence-zip.elf` after the AVL
set operations and cached reversal signatures.

## Cached AVL sequence folds

The generic sequence-fold template traverses a cached tree's bindings in inorder
for a left fold and reverse inorder for a right fold. Supply a scalar step
with a total builder and a proof that a binding and seed determine the
result. The accumulator equality interface uses reflexivity. The checked
conversions connect the direct traversals in both directions to their
corresponding generic list folds for any certified inorder view.

The concatenation laws compose the two child folds in traversal order to
obtain a fold of the balanced concatenation. The ordinal slice laws extract
three folds from a fold of the original sequence, with exact intermediate
accumulators. Left folds run through prefix, middle, suffix. Right folds run
through suffix, middle, prefix. The concrete natural-key instance checks both
orders on keys 0, 2, 4 with the half-open interval [1,2).

The generated signature loads after the cached ordinal slice and splice
signatures, which provide inorder reconstruction and balanced concatenation.

## Cached AVL sequence prefix annotation

The prefix annotation traverses the cached tree in inorder, applies a scalar
step to each binding and current accumulator, and uses the resulting
accumulator and old value to compute the new value. Supply total builders for
both scalar operations. The checked layout witness preserves shape, key and
cached subtree count at every path. The output also has the original AVL
height, and its final accumulator has a cached left-fold derivation using the
same steps. The inorder correspondence reproduces the full annotated
sequence as a stateful list scan. It has one output binding per input binding,
with the value computed after visiting that binding.

The example replaces the accumulator with each visited key and stores a
bit indicating whether that accumulator is nonzero. It checks output bits
0, 1, 1 and final accumulator 4 for the input keys 0, 2, 4. The generated
signature loads after the cached AVL sequence fold.

## Stable cached AVL sequence merge

The stable merge takes two cached sequences with sorted inorder witnesses.
It runs the existing counted list merge on their inorder sequences and builds
a balanced exact cache by prepending each merged binding with cached AVL join.
The resulting inorder is the exact sorted list-merge output. On equal keys
the merge emits the left binding first and keeps both payloads. This sequence
operation allows repeated keys.

The result's stored count is the sum of the input counts and bounds the list
merge's key comparisons. That count measures the merge comparisons only.
The natural-key example merges two equal-key singletons, checks the order of
their distinct bit payloads, and verifies that exactly one comparison is made.
The generated signature loads after the sorting arithmetic and cached AVL
join and its inorder laws.

## Stable cached AVL mergesort

Cached AVL mergesort splits the input by ordinal at the rounded half,
recursively sorts the two balanced cached pieces, and uses the stable cached
merge to combine their results. The checked inorder witness gives the exact
list mergesort derivation with its comparison count. Inputs need an exact
cache and AVL balance and may include duplicate keys.

The resulting cache preserves the input cardinality. The checked comparison
budget is the input cardinality times its ceiling base-two logarithm, with
height zero for empty lists and singletons. The budget covers key comparisons
during merges. The example sorts keys 1, 0, 1 in three comparisons and checks
the original order of the distinct payloads at key 1. The signature loads
after cached sequence merge.

## Adaptive cached AVL sort

The adaptive sort checks successive inorder pairs for the first inversion.
A successful scan proves sortedness and returns the original tree, cache,
and balance witness. It uses zero key comparisons on an empty sequence and
exactly `n − 1` on a nonempty sorted sequence. A failed scan certifies an
adjacent inversion and uses at most `n − 1` comparisons.

On failure the algorithm runs cached stable mergesort on the original
sequence and returns its exact list mergesort derivation. The comparison
ledger records the sum of probe and merge comparisons. Both branches preserve
cardinality and provide sorted inorder. The examples check two probes on
already sorted keys 0, 1, 1 and one probe followed by three merge comparisons
on keys 1, 0, 1. The signature loads after cached sequence mergesort.

## Strictly descending cached AVL fast path

The descending probe tries every adjacent pair in order until it encounters a
nondecreasing pair. Successful nonempty inputs use exactly `n − 1` comparisons.
The checked strict-order witness puts each binding above every later binding.
This excludes ties on the mirror path. Mirroring yields exact reversed sorted
inorder at the original size and AVL height.

An equal or increasing adjacent pair dispatches to the existing adaptive
stable sort. The returned comparison ledger adds the descending probes to
the fallback's comparisons, and the fallback retains its exact list
semantics. The checks include keys 2, 1, 0, which take two probes and the mirror
path, and keys 1, 1, 0, which preserve the two equal-key payloads in input
order. The signature loads after adaptive sort and uses the natural-key
strict transitivity lemma from descending natural mergesort.

## Cached AVL natural runs

The natural-run recognizer compares every adjacent inorder pair once. It
partitions the input into greedy nonempty nondecreasing or strictly
decreasing runs, retaining an exact concatenation witness and the boundary
comparisons. For nonempty inputs its comparison ledger is exactly `n − 1`.
The empty input has zero comparisons.

The cached builder materializes each run with ordinal split. It keeps
nondecreasing slices and mirrors strictly decreasing slices at the same
size and AVL height. A checked forest interface exposes the exact sorted
inorder lists for later merging. Equal keys stop descending runs, so the
mirrors never exchange equal-key payloads. The example checks two runs
separated by a tie on input keys 2, 1, 1, 0 and checks the normalized forest.
The signature loads after the descending cached AVL fast path.

## Stable cached AVL natural mergesort

The sorter detects and normalizes natural runs, then repeatedly merges
neighboring cached runs left first. It carries a trailing unpaired run
through each pass. The actual splits, mirrors, and merges yield an exact
derivation in the existing directional list natural mergesort. The final
cache has sorted inorder, a permutation witness, the original cardinality,
and the same projection of payloads at every key.

For input size `n` and detected run count `r`, the checked budget is
`max(n − 1, 0) + n⌈log₂ r⌉` key comparisons, taking depth zero for
zero or one run. The count covers run detection and merge comparisons.
The example sorts keys 2, 1, 1, 0 in six comparisons with a budget of seven,
preserving the two distinct payloads at key 1. The signature loads after
cached AVL natural runs.

## Cached AVL natural mergesort reconstruction work

The merge-phase work theorem consumes the actual cached sort derivation.
It counts join launches, spine descents, and individual rotations during
reconstruction, separately from the sort's key comparisons. Each rebuild
launches exactly one join per merged binding. A pass adds the work of its
paired runs and charges zero to a carried singleton. The collapse sums
these counts over the executed passes.

This measure covers rebuilds of merged runs. Run detection, prior ordinal
splits and mirrors, traversal, and arithmetic are outside the metric. On the
fixture with keys 1, 0, 1 the single merge rebuild launches three joins,
descends one spine edge, and performs zero rotations. The signature loads
after cached natural mergesort.

### Bounds on reconstruction work

For input size `n`, detected run count `r`, and actual join launches `J`,
natural mergesort launches at most `n⌈log₂ r⌉` reconstruction
joins. Every pass preserves the total run length and launches at most one
join per binding. The depth is zero for zero or one run.

The checked spine allowance is `Jn`, using the input size as a uniform
upper bound on the height of each cached rebuild tail. The rotation allowance
is twice the actual number of spine descents. The work certificate carries
that rotation bound, and the reconstruction theorem returns both the launch
and spine budgets. The original adaptive comparison bound is still supplied
by the sort derivation. The bounds signature loads after the exact
reconstruction accounting.

The logarithmic spine theorem uses the fact that each prepend join's tail
has at most `n − 1` bindings. Its AVL height is therefore at most
`2⌈log₂ n⌉ + 1`, with the library's zero-depth convention for
`n = 0` or `n = 1`. This yields a second checked spine allowance of
(J`2⌈log₂ n⌉ + 1`) for the same exact reconstruction counts
and the same run-dependent launch budget.

## Cursor-based cached AVL merge reconstruction

Given an exact length, the cursor builder computes the two subtree sizes,
consumes the left prefix, reads the root, and consumes the right prefix. It
returns any unconsumed suffix exactly. Each output cache stores its exact
subtree count, and the generic size-balance theorem supplies AVL balance.
A separate traversal proof gives the exact consumed inorder prefix.

The linear merge entry point uses the same stable counted list merge and
builds its output with the cursor. On `n` merged bindings it reads `n`
bindings, assembles `n` nodes, and launches zero joins. The comparison
theorem reuses an actual prepend-merge derivation for the same inorder
output and shows its `n` join launches alongside the new counts. This
abstract metric counts cursor reads and cache construction. It omits
arithmetic and construction of proof witnesses. The checked examples cover
an unconsumed suffix and a duplicate key with distinct left and right
payloads.

The signature loads after the existing cached natural mergesort work bounds,
whose exact prepend accounting is used for the comparison theorem.

## Cached natural mergesort with cursor reconstruction

The cursor-based natural sort runs the same directional run recognition,
normalization, and neighboring merge schedule. Each merge uses the cursor
builder to assemble the next cached run. The resulting list derivation
still supplies sortedness, permutation, stability at every key, and the
comparison allowance of at most max(n − 1, 0) + n⌈log₂ r⌉ for input size n
and detected run count r.

The merge-pass reconstruction ledger counts actual cursor reads and node
assemblies. These counts agree, and each is at most n⌈log₂ r⌉. Each pass
preserves total run length, and carrying an unpaired run consumes none of
this budget. The metric covers reconstruction of merged runs. The examples
check the three-binding work ledger and the four-binding tie order and
comparison count. The cursor-based signature loads after linear rebuild.

### Cursor reconstruction arithmetic

The arithmetic ledger follows the actual cursor builder execution. Each
node requests one floor half, one complementary half, two fit
transports, one successor adjustment and one sum reassociation. Charging
each request one unit gives exactly 6n arithmetic requests. The n
cursor reads and n cache assemblies give 8n combined traversal units.
The whole-list entry point adds two setup requests for the initial size
bound and the zero-remainder sum.

A second ledger measures proper recursive calls inside the actual unary
halving and complement derivations. At a node with s bindings each
helper calls itself exactly floor((s − 1)/2) times. If their common
count summed over all nodes is q, the expanded metric is 8n + 2 + 2q.
This metric charges the selected recursive calls in addition to the
abstract requests. It excludes the recursive costs of other arithmetic
helpers and the later construction of inorder and AVL proof witnesses.
The three-binding query checks 18 arithmetic requests, 26 setup and
traversal units, and 28 units in the expanded metric.

The unary split bound for an input of n bindings is q ≤ n⌈log₂ n⌉,
with depth zero for an empty or singleton input. The proof bounds
each child by half the current power-of-two capacity and sums the
actual recursion counters. It applies to each split helper's shared
count q. Substituting into the expanded ledger gives the upper bound
8n + 2 + 2n⌈log₂ n⌉ under that cost model.

For a perfect size n = 2ʰ − 1, the checked trace satisfies the exact
recurrence q₀ = 0 and qₕ₊₁ = (2ʰ − 1) + 2qₕ. The proof identifies both
children as having size 2ʰ − 1 and proves that the perfect recursion
count is unique at each height. The height-two fixture has q = 1.

The closed form for perfect sizes is q = (h − 2)·2ʰ⁻¹ + 1 for h ≥ 2.
A separate height-one theorem gives q = 0, the value of the same formula
when evaluated with signed arithmetic. The closed-form proof works
directly with natural numbers by writing h = e + 2. The height-three
query rebuilds seven bindings and checks q = 5 for each split helper.

### Expanded work across natural merge passes

The expanded ledger follows the actual cursor natural sort. If the merge
passes read W bindings, execute M rebuilds, and make Q proper recursive
calls per split helper in total, their reconstruction work is exactly
8W + 2M + 2Q. The proof charges no reconstruction to a carried singleton.
It checks M ≤ W and Q ≤ W⌈log₂ n⌉ using the original input's capacity for
every rebuilt run. With B = n⌈log₂ r⌉, reconstruction therefore costs at
most 8B + 2B + 2B⌈log₂ n⌉ for r detected runs.

The combined ledger adds all of the sort's key comparisons to that
reconstruction measure, using the existing adaptive comparison bound.
The metric covers comparisons during run recognition and merging, and
expanded cursor reconstruction during merges. It leaves the cost of
ordinal splitting and mirroring before the merge passes outside the
ledger. The three-binding fixture checks 28 reconstruction units and
four key comparisons, with a combined bound of 47.
