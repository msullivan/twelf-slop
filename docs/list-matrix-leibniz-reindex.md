# Reindexing finite Leibniz term sums

`templates/list-matrix-leibniz-reindex.gelf` proves that two distinctly labelled term lists have equal scalar sums if each covers the other's exact label and weight pairs. Lists may enumerate the same terms in different orders. A cover records one matching target position for each source term. Distinctness is a property of the vector labels, so repeated labels conflict even if the weights differ.

`matrix-leibniz-terms-reindex` removes a source head and its matched target position, builds both covers for the shortened lists, and repeats on the remaining source terms. Associativity and commutativity move the removed contribution to the front of the target sum. Equality of the remainder sums then gives equality of the original sums. The scalar parameters and required total relations appear at the top of the template.

An existing strict ordering certificate yields distinctness through `matrix-leibniz-ordered-distinct`. For arbitrary term order, `templates/list-matrix-leibniz-reindex-distinct.gelf` decides distinctness and returns two different membership positions of the same label on failure. The failure witness is incompatible with equality of those membership proofs, which lets an independent uniqueness theorem recover structural distinctness.

The existing binary-field Leibniz instance checks both a nontrivial reordering and duplicate detection for unequal weights at the same label.
