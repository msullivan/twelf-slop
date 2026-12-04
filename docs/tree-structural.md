# Generic structural laws for binary trees

The generic tree represents an empty tree or a labeled node with ordered left and right subtrees. The new operations reuse that representation and work for any element type.

- [Size and height](../templates/tree-measures.gelf) count labeled nodes and the number of nodes on a longest root-to-leaf path, respectively. The empty tree has size and height zero. Both measures are total and unique. Mirroring preserves both measures.
- [Traversals](../templates/tree-traversal.gelf) produce lists using the generic append relation. Preorder visits root–left–right, inorder visits left–root–right, and postorder visits left–right–root. Each traversal is total and produces a list of length equal to the tree size. [Traversal laws](../templates/tree-traversal-laws.gelf)
- Mirroring a tree reverses its inorder list. Given a mirror derivation and the original inorder derivation, the theorem returns an inorder derivation for the mirror and a reversal derivation for its labels.

## Load order and examples

Load [`math/nat-max.elf`](../math/nat-max.elf) after `math/nat.elf`. Load `build/tree-structural.elf` after `build/collections.elf`, `build/list-structural.elf`, and `math/nat-max.elf`.

[The instance file](../instances/tree-structural.elf.in) adds the measures to the existing natural-number trees and instantiates measures and traversals for the existing bit element type. Nine queries use a four-node asymmetric bit tree to check size, height, all three visit orders, preservation under mirroring, and the inorder reversal and length laws.

## Balanced construction from lists

`tree-balanced-from-list-EL` constructs a tree for any list in the
element type `EL`. Its inorder traversal is exactly the supplied list,
including duplicate labels, and its node count equals the list length.
At every node the right subtree has the same number of nodes as the
left or one more. Its height is also equal to the left subtree's height
or one level greater.

[`templates/tree-balanced.gelf`](../templates/tree-balanced.gelf) picks
a root by splitting the elements other than the root into floor and
ceiling halves. The proof recurses with a decreasing upper bound on the
list length and returns the inorder and cardinality witnesses.
[`templates/tree-balanced-height.gelf`](../templates/tree-balanced-height.gelf)
shows that increasing the size of a recursively size-balanced tree by
zero or one increases its height by zero or one. Comparing the children
at each node then gives the height-balance witness.
[`math/nat-halves.elf`](../math/nat-halves.elf) and
[`math/nat-near-halves.elf`](../math/nat-near-halves.elf) prove the
arithmetic facts used in the two arguments.

[`instances/tree-balanced.elf.in`](../instances/tree-balanced.elf.in)
instantiates the constructor for natural and bit labels. Its checked
queries cover the empty list, a pair of natural labels, and a three-bit
list with a duplicate. Regenerate the signatures with
`make build/tree-balanced.elf`.
