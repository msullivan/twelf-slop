# Exact counts of labeled CNF parse trees

`ck-numbered-parses-build` computes the number of distinct labeled
parse trees for a nonempty word and a chosen grammar nonterminal.
`ck-word-tree-count-build` counts at the grammar's start symbol and
handles the optional epsilon parse.

The count comes with a numbering of the trees. Its positions range
from zero up to the count, exclusive.

- `ck-numbered-parses-at` constructs a real source parse for any
  position and returns its labeled tree.
- `ck-numbered-parses-cover` assigns a position to the labeled tree
  of any supplied derivation.
- `ck-numbered-parses-unique-position` proves that the same labeled
  tree cannot occupy two positions.

The numbered tree distinguishes nonterminal labels, leaf letters,
and binary shape. Multiple occurrences of one production can yield
the same tree, and that tree is listed once. The algorithm first
enumerates the full derivation list, which can grow exponentially,
then projects and deduplicates its trees.

`ck-count-at-least-two-ambiguous` extracts two actual parses with
different labeled trees when the count is at least two.
`ck-count-at-most-one-refute` refutes any proposed ambiguity when
the count is at most one.

Load `cfg-tree-numbering.elf`, `cfg-tree-numbering-members.elf`,
`cfg-parse-tree-catalog.elf`, and `cfg-parse-tree-count.elf` in order
after `cfg-parse-ambiguity.elf` and `cfg-language.elf`.
Load `cfg-parse-tree-count-examples.elf` after
`cfg-parse-ambiguity-examples.elf`. Closed queries check counts of
two and five for the bracketings of `000` and `0000`, count one for
duplicate identical terminal rules, and count zero for rejection.
