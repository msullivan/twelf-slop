# Union of context-free languages

`cu-compile` constructs a general CFG for the union of two general CFG languages. It reuses the disjoint nonterminal ranges and renamed operand tables from [concatenation](cfg-concatenation.md). The fresh start has two unit productions, one naming each operand's start. The epsilon behavior of each operand is inherited through its unit production.

`cu-language-preserve` constructs a combined parse from a membership proof for either operand. `cu-language-reflect` identifies which fresh production was used and recovers an actual derivation in that original operand. The witness type `cu-word` records the side even when both languages contain the word.

Load `computability/cfg-union.elf` and `computability/cfg-union-language.elf` after `cfg-concatenation-language.elf`. Load `computability/cfg-union-examples.elf` after `cfg-concatenation-examples.elf`. The three closed queries recover left and right terminal proofs and a right epsilon proof.
