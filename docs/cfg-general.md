# Normalizing general finite context-free grammars

The source grammar accepts any finite list of productions over bounded
nonterminals and the binary terminal alphabet. Each nonempty right-hand
side is a sequence of terminal or nonterminal atoms, including a single
nonterminal. Explicit epsilon productions are stored as a list of
left-hand sides. Rules may be recursive, and terminals may mix freely
with nonterminals inside a right-hand side.

The first pass adds three private nonterminals. Two have a single
terminal rule each, so terminals inside sequences become ordinary
nonterminal references. The third has a single epsilon rule and an
empty row of nonempty productions. A unit rule `A → B` becomes
`A → B E`, where `E` is the private epsilon nonterminal. Original
indices and epsilon rules are shifted past the three private rows.

The result feeds [long epsilon normalization](cfg-long-epsilon.md),
which binarizes sequences, removes epsilon and unit productions,
and preserves an optional empty word at the start. The solver runs
the certified chart parser on the resulting CNF grammar.

## Checked results

All totality claims use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-full-compile` | A finite source table and explicit epsilon rules | The padded long epsilon grammar and its mapping |
| `cfg-full-private-terminal` | A mapped private terminal and a target derivation | Equality with that terminal's single-symbol yield |
| `cfg-full-private-empty-only` | A target derivation at the private epsilon label | Equality with the empty yield |
| `cfg-full-image-preserve`, `cfg-full-image-reflect` | The private-symbol encoding and a language derivation | A derivation of the same word on the other side |
| `cfg-full-cnf-build` | A general finite grammar machine | Its CNF image and a composition certificate |
| `cfg-full-cnf-preserve`, `cfg-full-cnf-reflect` | The composition certificate and a language derivation | A derivation of the same word on the other side |
| `cfg-full-parse` | A general grammar machine and binary word | A source derivation or a certified rejection through the CNF image |
| `cfg-full-result-conflict` | Compilation, chart rejection, and an alleged source derivation | A contradiction |

Reflection uses the exact yields of the private symbols to recover the
original mixed sequence or unary rule. The chart example uses
`A → B` and `B → 0 B | ε`, recognizes `0`, and reconstructs the
original unary step. A separate encoding example checks the target
sequence for the mixed right-hand side `0 B 1`.

## Load order

Load the following after
[`cfg-long-epsilon-language.elf`](../computability/cfg-long-epsilon-language.elf).

1. [`cfg-general.elf`](../computability/cfg-general.elf)
2. [`cfg-general-rules.elf`](../computability/cfg-general-rules.elf)
3. [`cfg-general-compile.elf`](../computability/cfg-general-compile.elf)
4. [`cfg-general-preserve.elf`](../computability/cfg-general-preserve.elf)
5. [`cfg-general-reflect.elf`](../computability/cfg-general-reflect.elf)
6. [`cfg-general-language.elf`](../computability/cfg-general-language.elf)
