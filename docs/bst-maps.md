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
