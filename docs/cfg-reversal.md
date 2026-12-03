# Reversal of context-free languages

`cr-machine-build` reverses a Chomsky normal form grammar by exchanging the two nonterminals in each binary rule. Terminal rules, start nonterminal, epsilon flag, and production row positions are preserved. `cr-derive` constructs a reversed-word parse by recursively reversing the children of each binary node and exchanging them. `cr-reverse-split` proves that concatenated child yields reverse in the opposite order.

`cr-language-preserve` and `cr-language-reflect` give both membership directions for any supplied binary-word reversal. For any target word, the checked word reversal operation computes its unique original word. The reversed grammar therefore accepts exactly the reversals of source words.

`cr-general-build` first applies the general CFG language normalization theorem, then reverses its CNF result. `cr-general-preserve` and `cr-general-reflect` prove the same two membership directions for the original general grammar, including epsilon. This closure result concerns recognized languages. It gives no derivation-count correspondence through normalization.

Load after `automata-word-reverse.elf` and `cfg-general-language.elf`.

1. `computability/cfg-reverse-word.elf`
2. `computability/cfg-reverse.elf`
3. `computability/cfg-reverse-language.elf`
4. `computability/cfg-general-reverse.elf`
5. `computability/cfg-reverse-examples.elf`

The closed tests check reversal from `01` to `10` and reflection back to `01` for both a CNF grammar and a general grammar. They also check preservation of epsilon.
