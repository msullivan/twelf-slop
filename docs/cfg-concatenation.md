# Concatenation of context-free languages

`cx-compile` takes two general CFGs and constructs a general CFG for their language concatenation. It places the left operand and right operand in disjoint nonterminal ranges below a fresh start. It renames every old rule reference and epsilon seed into its own range. The fresh start has a single production with the two encoded starts in left-to-right order.

`cx-derive-forward` and `cx-derive-back` transport complete operand derivations at their encoded indices. Any epsilon occurrence at an encoded nonterminal comes from the same operand. The fresh start has no direct epsilon production. It derives epsilon exactly when both operand factors can derive epsilon through the new binary rule.

`cx-language-preserve` constructs a generated-grammar parse from two original source derivations and their word concatenation. `cx-language-reflect` recovers both original derivations and the exact word concatenation from a generated-grammar parse. The result holds directly for general grammars and their original productions.

Load after `automata-product-index.elf` and `cfg-kleene-star-language.elf`.

1. `computability/cfg-concat-ranges.elf`
2. `computability/cfg-concat-rename.elf`
3. `computability/cfg-concat-blocks.elf`
4. `computability/cfg-concat-local.elf`
5. `computability/cfg-concat-embedding.elf`
6. `computability/cfg-concat-transport.elf`
7. `computability/cfg-concatenation.elf`
8. `computability/cfg-concatenation-language.elf`
9. `computability/cfg-concatenation-examples.elf`

The closed round trips recover a left `0` and a right `1` from `01`, recover an empty left factor, and recover two empty factors from the empty word.
