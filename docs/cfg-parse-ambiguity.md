# Enumerating CNF parses and deciding ambiguity

`ck-enum-build` computes a finite list of parses of a nonempty word
from a chosen grammar nonterminal. The list's type ensures every entry
is a valid grammar derivation. `ck-enum-cover` proves that every
supplied derivation occurs in the list, including its exact production
occurrences and split evidence.

`ck-word-ambiguity-decide` returns one of three outcomes for a
nonempty word and chosen nonterminal.

- No parse. The exhaustive empty list refutes every claimed derivation.
- One labeled parse tree. A representative parse is included, and
  `ck-unambiguous-canonical` proves every derivation has the same tree.
- Two distinct labeled parse trees. The result contains both valid
  parses and a witness of a differing shape, nonterminal, or leaf.

Trees retain terminal letters and nonterminal labels. Repeated copies
of an identical grammar production can contribute separate derivations
to the exhaustive list, with the same labeled tree. The uniqueness
decision compares labeled trees.

`ck-root-ambiguity-decide` handles binary words, including epsilon,
at the grammar's start symbol. `ck-bounded-ambiguity-decide` scans
all words below a strict length bound and returns a concrete ambiguity
or an exhaustive unambiguity certificate. For a CNF grammar with a
finiteness certificate, `ck-finite-ambiguity-decide` applies that
scan to a cutoff covering the entire language.

Load the files in order after `cfg-language.elf`,
`automata-min-separate.elf`, `automata-nerode-table.elf`, and
`cfg-finiteness.elf`.

1. `cfg-parse-lists.elf`, `cfg-parse-enumeration.elf`,
   `cfg-parse-list-members.elf`, `cfg-parse-proof-equality.elf`, and
   `cfg-parse-enumeration-complete.elf`.
2. `cfg-parse-trees.elf`, `cfg-parse-tree-compare.elf`, and
   `cfg-parse-ambiguity.elf`.
3. `cfg-word-ambiguity.elf`, `cfg-bounded-ambiguity.elf`, and
   `cfg-finite-ambiguity.elf`.
4. `cfg-parse-ambiguity-examples.elf`, after
   `cfg-pumping-examples.elf` and `cfg-finiteness-examples.elf`.

The examples check absent words, identical trees from duplicate
productions, different bracketings of `000`, and the bounded and
finite-language decision entry points.
