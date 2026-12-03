# Kleene star of a context-free language

`cs-star-build` compiles a general CFG to another general CFG for its Kleene star. It adds a fresh start nonterminal with an epsilon seed and the single nonempty production `S' → S S'`. The previous grammar is shifted one position as a block. Old references and epsilon seeds are shifted with it, so old rules never invoke the fresh start. `cs-derive-forward` and `cs-derive-back` transport complete old derivations across this embedding.

`cs-word-star M W` represents a finite factorization of the word `W` into members of the language of `M`, including the empty factorization. `cs-star-preserve` constructs a generated-grammar parse from any such factorization. `cs-star-reflect` recovers a factorization from any generated-grammar parse. Each recovered factor includes a derivation in the original grammar. The proof allows epsilon factors when the source derives them. It works directly with the general grammar syntax and does not depend on a normalized grammar.

Load after `cfg-general-language.elf`, `cfg-productive-item-decision.elf`, `cfg-pump-word-frame.elf`, and the binary-word append helpers.

1. `computability/cfg-start-shift.elf`
2. `computability/cfg-start-shift-correct.elf`
3. `computability/cfg-star-joins.elf`
4. `computability/cfg-kleene-star.elf`
5. `computability/cfg-kleene-star-language.elf`
6. `computability/cfg-kleene-star-examples.elf`

The closed queries check a two-factor round trip for `0101` from the source language containing only `01`, and acceptance and reflection of the empty factorization.
