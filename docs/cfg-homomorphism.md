# Homomorphic images of context-free languages

`dh-compile` constructs a general CFG for the direct image of an original general CFG under a binary word homomorphism. The compiler adds exactly two nonterminals. One derives the fixed image of zero and the other derives the fixed image of one. A nonempty image is represented by a single terminal-only right-hand side, and an empty image by a helper epsilon rule. Each old terminal occurrence becomes a reference to the corresponding helper. Old nonterminal references, the start, and original epsilon seeds shift past the two helpers.

The compiler works directly on original general grammar rows and right-hand sides. `dh-derive-forward` transports an actual original derivation to a mapped derivation with an exact word-image witness. `dh-derive-back` recovers an original derivation from any mapped derivation at a shifted original nonterminal. The proof interprets each helper as its fixed image, recovers shifted source rules at their original slots, and transports the ordered joins in each source right-hand side.

`dh-language-preserve` proves that the homomorphic image of any original member belongs to the compiled grammar. `dh-language-reflect` recovers a preimage, its original membership proof, and its homomorphism witness from any compiled-grammar member. The reflection result applies when different preimages yield the same output, including erasing substitutions.

Load after `cfg-kleene-star-language.elf`, `regex-homomorphism-correct.elf`, and `cfg-inverse-homomorphism-exact.elf`. The last prerequisite supplies the generic uniqueness of a word's homomorphic image and equality transport for grammar membership.

1. `computability/cfg-homomorphism-fragments.elf`
2. `computability/cfg-homomorphism-rows.elf`
3. `computability/cfg-homomorphism-seeds.elf`
4. `computability/cfg-homomorphism-compile.elf`
5. `computability/cfg-homomorphism-joins.elf`
6. `computability/cfg-homomorphism-derivations.elf`
7. `computability/cfg-homomorphism-language.elf`
8. `computability/cfg-homomorphism-examples.elf`

The closed tests exercise the mixed image `010 → 10`, a fully erasing homomorphism with a nonempty original parse, and an original epsilon derivation.
