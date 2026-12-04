# Regular substitution for context-free grammars

Given a general binary CFG and two binary DFAs, `rs-compile` constructs a general CFG for the regular substitution. For a source word, choose one word accepted by the corresponding DFA at each letter, then concatenate the choices in source order. An accepting DFA can contribute an empty factor. The empty source word contributes the empty word with no choices.

`rs-language-preserve` takes a source membership and a supplied `rs-word` certificate and gives membership in the compiled grammar. `rs-language-reflect` takes a compiled membership and returns a source word, its membership proof, and an `rs-word` certificate for the given output word. Each certificate records an acceptance derivation at every source letter and the exact concatenation of the factors.

The compiler first makes a right-linear CFG for each DFA. For each state and letter its row contains the letter followed by the next state, and accepting states have epsilon seeds. The two DFA grammars go into disjoint ranges. A separate range holds the rewritten source grammar with each terminal replaced by the start of its corresponding DFA grammar. The original source start and epsilon seeds are relocated into the source range.

## Files in load order

- `dfa-to-cfg.elf` and `dfa-to-cfg-correct.elf` build the right-linear grammar and prove both directions of its language correspondence.
- `cfg-regular-substitution-factors.elf` defines letter and word witnesses and proves their split and join operations.
- `cfg-regular-substitution-helpers.elf` constructs the disjoint DFA helpers and proves their factor languages.
- `cfg-regular-substitution-rows.elf` defines source rule rewriting, and `cfg-regular-substitution-local.elf` transports exact source table occurrences.
- `cfg-regular-substitution-compile.elf` constructs the finite grammar, combines the epsilon seeds, and provides encoded source lookup.
- `cfg-regular-substitution-transport.elf` proves both directions on derivations, recovering factors from the helper parses.
- `cfg-regular-substitution-language.elf` gives the public word-level theorems.
- `cfg-regular-substitution-examples.elf` compiles the source word `01` with the regular substitutions `0 ↦ {0,1}*` and `1 ↦ {ε}`, derives `11` from the factors `11` and `ε`, and recovers `01` and its factors.
