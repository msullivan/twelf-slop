# From long nullable productions to a CNF chart

The source grammar has terminal rules, explicit epsilon rules, and
right-hand sides comprising two or more nonterminals. Its derivations
allow any constituent of a long sequence to produce the empty word.
This extends [nonempty binarization](cfg-binarize.md) to preserve empty
and nonempty yields through auxiliary labels.

Binarization first builds the indexed binary grammar. It emits an
explicit epsilon rule at each mapped original label with a source
epsilon rule. Auxiliary labels derive the empty word through their
binary rules whenever both constituents are nullable. The
[epsilon and unit elimination stages](cfg-nullable.md) then calculate
the start symbol's empty-word flag and produce CNF. The final entry
point runs the [verified chart parser](cfg-chart.md).

## Checked results

All totality claims use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-long-eps-seed-build` | A binarization layout and source epsilon rules | The target list of explicit epsilon rules |
| `cfg-long-eps-seed-preserve`, `cfg-long-eps-seed-reflect` | The seed mapping and a source or target occurrence | The mapped epsilon rule or its original rule and label |
| `cfg-lex-binarize` | A grammar with long rules and epsilon seeds | A binary epsilon grammar and a compilation certificate |
| `cfg-lex-binarize-preserve`, `cfg-lex-binarize-reflect` | A compilation, an original label position, and a derivation | A derivation with the same yield on the other side |
| `cfg-lex-cnf-build` | A long epsilon grammar machine | A CNF machine and a certificate composing the three passes |
| `cfg-lex-cnf-preserve`, `cfg-lex-cnf-reflect` | The composed certificate and a language derivation | Membership on the other side |
| `cfg-lex-parse` | A source machine and a binary word | A source parse or a certified rejection through its CNF image |
| `cfg-lex-result-conflict` | A compilation, a target rejection, and alleged source membership | A contradiction |

The examples use `A → BCB`, `B → 0 | ε`, and `C → 1`. The parser
accepts `1` and reconstructs both omitted `B` derivations. It rejects
`0` and the empty word, then accepts the empty word when `A → ε`
is added. The compilation phases carry proof certificates and may repeat
finite reachability searches. The chart's candidate bound applies to the
compiled grammar.

## Load order

Load these after [`cfg-binarize-language.elf`](../computability/cfg-binarize-language.elf),
[`cfg-epsilon-language.elf`](../computability/cfg-epsilon-language.elf),
and [`cfg-chart.elf`](../computability/cfg-chart.elf).

1. [`cfg-long-epsilon-seeds.elf`](../computability/cfg-long-epsilon-seeds.elf)
2. [`cfg-long-epsilon.elf`](../computability/cfg-long-epsilon.elf)
3. [`cfg-long-epsilon-preserve.elf`](../computability/cfg-long-epsilon-preserve.elf)
4. [`cfg-long-epsilon-reflect.elf`](../computability/cfg-long-epsilon-reflect.elf)
5. [`cfg-long-epsilon-language.elf`](../computability/cfg-long-epsilon-language.elf)
