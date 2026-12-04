# Canonical minimal DFA tables for finite general CFGs

`gfc-compile` constructs a canonical table from a finiteness certificate. `gfc-compile-trie` takes the grammar's exact accepted-word trie directly. Each state is named by its shortest access word, with lexicographic order breaking length ties. The binary alphabet orders zero before one. Every row contains the acceptance bit and the two successors' names. Rows are listed in shortlex order. These word keys expose the breadth-first numbering without requiring a separate numeric relabeling of the underlying DFA.

`gfc-canonical-agree` proves that equivalent original CFGs have equal tables. It rules out a DFA distinguishing word by transporting its accepting derivation between the original grammars, then applies the canonical DFA uniqueness theorem.

`automata-canonical-reflect.elf` proves that equal tables yield equal acceptance bits. It starts from the empty access word and follows the matching rows one symbol at a time. `gfc-left-right` and `gfc-right-left` use these runs to transfer actual original derivations. `gfc-canonical-reflect` applies the exact trie equivalence decision and rules out any reported discrepancy, yielding the same checked grammar-equivalence certificate used by the forward theorem.
