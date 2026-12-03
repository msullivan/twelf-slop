# Diagonal halting is creative

[Productivity](../computability/pr-halting-creative.elf) uses the
primitive-recursive identity map. Given a valid unary code (c)
for a recognizer disjoint from diagonal halting, the map returns
(c). A proposed diagonal halt at (c) reflects to acceptance
by the supplied recognizer at (c). Conversely, that recognizer's
acceptance at (c) implies a diagonal halt. Disjointness refutes
either proposed evaluation. Thus the productive output comes
with two checked exclusion judgments, without choosing a side
of a halting dichotomy. Together with the diagonal halting
semidecision, this gives the creative-set certificate.

Load `pr-halting-creative.elf` after `pr-gap-sigma2.elf`.
All theorems use the empty LF context.
