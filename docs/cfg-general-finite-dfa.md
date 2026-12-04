# DFA reconstruction for finite general CFG languages

A finite binary context-free grammar language can be compiled to an ordinary complete DFA. The compiler starts with a finiteness witness or an exact trie and returns the machine, its state count, and the exact strict length cutoff. The cutoff is zero for the empty language and one more than the longest accepted word otherwise. The grammar may contain epsilon and unit productions.

## Construction and correctness

- `automata-finite-trie-dfa-layout.elf` and `automata-finite-trie-dfa.elf` allocate one row per trie node plus a shared rejecting sink. A missing child points to the sink. A present child gets a disjoint block of rows. A node is accepting exactly when its empty suffix is marked accepting.
- `automata-finite-trie-dfa-lookup.elf` and `automata-finite-trie-dfa-path.elf` check how transitions and runs lift into the combined table. `automata-finite-trie-dfa-correct.elf` checks the two directions of trie evaluation and DFA acceptance for every input word.
- `automata-finite-trie-dfa-trim.elf` removes subtries with no accepted suffixes and proves preservation and reflection of membership. With strict cutoff (K), surviving nodes lie at depths below (K). The checked bound is (2^K) rows including the sink. Even a trie padded with rejecting branches yields this bound after pruning.
- `cfg-general-finite-dfa.elf` connects the compiled DFA to the original grammar. `gfd-language-forward` maps a grammar derivation to DFA acceptance. `gfd-language-back` recovers an original grammar derivation from DFA acceptance. `gfd-state-bound` computes the numerical bound and proves the state count is at most that bound.
- `cfg-general-finite-dfa-examples.elf` compiles a padded trie for the language `{epsilon, 00, 1}` to five states with bound eight and checks concrete acceptance and rejection. A separate total theorem transports the original epsilon fixture's derivation through the DFA and back, given the fixture's exact trie.

All compiler and correctness relations in this development are checked for their declared modes. The state bound counts table rows and allows different trie nodes with the same residual language.
