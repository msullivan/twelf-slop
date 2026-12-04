# Binarizing long context-free productions

The source grammar has finitely many bounded nonterminals. Each production
is either a terminal rule `A → 0` or `A → 1`, or a sequence of at least two
nonterminals. A machine additionally chooses a start nonterminal and an
optional empty-word flag. Unit productions have their own
[normalization pass](cfg-unit-normal.md).

The compiler enumerates labels for the original nonterminals and for the
suffixes of its right-hand-side sequences. A long sequence is split into
its first original nonterminal and a helper for its remaining suffix. A
two-symbol sequence is compiled directly to a binary production. The
layout certificate ensures that the suffix helper exists at each split.
The compiler constructs the target index of the start symbol as well as
the compiled grammar. Helpers are allocated per suffix occurrence, so
the layout can include repeated suffix labels or helpers that the start
symbol never uses.

## Checked results

All totality claims use the empty LF world.

| Declaration | Input | Output |
| --- | --- | --- |
| `cfg-bin-layout-build` | A finite source grammar | A suffix-closed layout of original and auxiliary labels |
| `cfg-bin-grammar-layout-member` | A layout contribution and a source sequence occurrence | Membership of the sequence's auxiliary label in that layout |
| `cfg-binarize` | A finite source grammar | A CNF grammar, target label layout, and compilation certificate |
| `cfg-bin-compiled-base` | A compilation and an original nonterminal | A matching target nonterminal and label witness |
| `cfg-binarize-preserve` | A compilation, an original label position, and a source derivation | A CNF derivation of the same word at the mapped position |
| `cfg-binarize-reflect` | A compilation, an original label position, and a CNF derivation | A source derivation of the same word |
| `cfg-bin-language-preserve`, `cfg-bin-language-reflect` | A machine compilation and a derivation | A membership proof in the other language, including the optional empty word |
| `cfg-long-parse` | A source machine and binary word | A source parse or a rejection certificate through the CNF image |

For reflection, an auxiliary parse reconstructs a source derivation of
its exact suffix. An original label reconstructs a source production and
the parse of its full right-hand side. The executable examples compile
`A → BCBC, B → 0, C → 1`, accept `0101` with the original four-symbol
derivation, reject `0110`, and reject the empty word when its flag is
disabled.

## Load order

Load after [`cfg-language.elf`](../computability/cfg-language.elf) and
[`cfg-unit-indices.elf`](../computability/cfg-unit-indices.elf).

1. [`cfg-long.elf`](../computability/cfg-long.elf)
2. [`cfg-binarize-labels.elf`](../computability/cfg-binarize-labels.elf)
3. [`cfg-binarize-layout.elf`](../computability/cfg-binarize-layout.elf)
4. [`cfg-binarize-rules.elf`](../computability/cfg-binarize-rules.elf)
5. [`cfg-binarize.elf`](../computability/cfg-binarize.elf)
6. [`cfg-binarize-preserve.elf`](../computability/cfg-binarize-preserve.elf)
7. [`cfg-binarize-reflect.elf`](../computability/cfg-binarize-reflect.elf)
8. [`cfg-binarize-language.elf`](../computability/cfg-binarize-language.elf)
