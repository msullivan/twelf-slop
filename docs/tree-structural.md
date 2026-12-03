# Generic structural laws for binary trees

The generic tree represents an empty tree or a labeled node with ordered left and right subtrees. The new operations reuse that representation and work for any element type.

- [Size and height](../templates/tree-measures.gelf) count labeled nodes and the number of nodes on a longest root-to-leaf path, respectively. The empty tree has size and height zero. Both measures are total and unique. Mirroring preserves both measures.
- [Traversals](../templates/tree-traversal.gelf) produce lists using the generic append relation. Preorder visits root–left–right, inorder visits left–root–right, and postorder visits left–right–root. Each traversal is total and produces a list of length equal to the tree size. [Traversal laws](../templates/tree-traversal-laws.gelf)
- Mirroring a tree reverses its inorder list. Given a mirror derivation and the original inorder derivation, the theorem returns an inorder derivation for the mirror and a reversal derivation for its labels.

## Load order and examples

Load [`math/nat-max.elf`](../math/nat-max.elf) after `math/nat.elf`. Load `build/tree-structural.elf` after `build/collections.elf`, `build/list-structural.elf`, and `math/nat-max.elf`.

[The instance file](../instances/tree-structural.elf.in) adds the measures to the existing natural-number trees and instantiates measures and traversals for the existing bit element type. Nine queries use a four-node asymmetric bit tree to check size, height, all three visit orders, preservation under mirroring, and the inorder reversal and length laws.
