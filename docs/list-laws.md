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
