# Generic binary-tree folds

[`tree-fold.gelf`](../templates/tree-fold.gelf) takes an empty-tree result and a total node relation. At each node the relation receives the left result, the label, and the right result in that order. The resulting fold is total on closed trees.

[`tree-fold-mirror.gelf`](../templates/tree-fold-mirror.gelf) lifts symmetry of the node relation to mirror invariance of the fold. Its checked theorem transports a fold derivation to a derivation of the same result for the mirrored tree.

[`tree-fold-fusion.gelf`](../templates/tree-fold-fusion.gelf) lifts a relation between two result algebras to whole trees. The supplied laws relate the two empty values and construct a related target node result from a source node step and related child results. The checked theorem returns a target fold and evidence that its result is related to the source result.

Load `build/tree-folds.elf` after [the structural tree instances](tree-structural.md). [Its instance file](../instances/tree-folds.elf.in) proves that counting by a fold gives the existing structural size, proves mirror invariance of that count, and relates the count to a fold testing whether the tree is nonempty. Six queries exercise the empty case and the asymmetric four-node example.
