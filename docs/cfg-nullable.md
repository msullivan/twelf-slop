# Nullable derivations and epsilon elimination

The source grammar has finite indexed nonterminals, terminal rules,
binary nonterminal rules, and explicit epsilon rules. An epsilon rule
is given by its left-hand-side index. Source derivations concatenate
two possibly empty yields at a binary rule.

Nullability is computed by a finite work-list saturation. The cache
stores a derivation for every nonterminal it contains. At each iteration,
the algorithm uses an explicit epsilon rule or a binary rule with both
children already in the cache. A successful step removes one entry from
the pending list. If a scan cannot justify another step, every remaining
entry has blocked-rule evidence. This handles both productive recursive
cycles and cycles with no way to derive the empty word.

For nonempty words, epsilon elimination retains the source's terminal
and binary rules. For each binary rule and each nullable operand, it
emits a unit edge to the other operand. Each edge carries an original
rule occurrence and evidence that the removed operand derives the empty
word. The start symbol is tested separately to set the optional
empty-word flag. The generated unit graph feeds directly into
[unit elimination](cfg-unit-normal.md), then the
[verified CNF parser](cfg.md).

## Checked results

All totality claims use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-null-decide` | A finite grammar, its epsilon rules, and a nonterminal | A nullable derivation or a certified blocked result |
| `cfg-null-complete-hit` | A saturated cache certificate and a nullable derivation | Evidence that the index occurs in the cache |
| `cfg-null-refute` | A saturated cache certificate, a blocked index, and an alleged nullable derivation | A contradiction |
| `cfg-eps-normalize` | A finite grammar and its epsilon rules | An in-range unit network and an elimination certificate |
| `cfg-eps-normal-edge` | An eligible source operand omission and its nullability proof | The corresponding unit edge |
| `cfg-eps-normal-origin` | An elimination certificate and a generated unit edge | Its original binary rule and nullable omitted operand |
| `cfg-eps-preserve`, `cfg-eps-reflect` | An elimination certificate and a nonempty derivation on one side | A derivation of the same word and nonterminal on the other side |
| `cfg-eps-cnf-build` | An epsilon source machine | Its CNF image and a certificate composing epsilon and unit elimination |
| `cfg-eps-cnf-preserve`, `cfg-eps-cnf-reflect` | The composed certificate and a language derivation | A derivation on the other side, including the empty word |
| `cfg-eps-parse` | An epsilon source machine and a binary word | A source derivation or a certified rejection through its CNF image |

The saturation examples check a two-step nullable derivation and reject
an unsupported recursive rule. The compiler examples omit a nullable
left operand, recover the original source parse, and check both outcomes
for the empty word at the start symbol.

## Load order

The nullability signatures use the finite graph reachability and indexed
enumeration already loaded by the unit-elimination development. Load the
following six files after [`cfg-unit-members.elf`](../computability/cfg-unit-members.elf).

1. [`cfg-nullable.elf`](../computability/cfg-nullable.elf)
2. [`cfg-nullable-cache.elf`](../computability/cfg-nullable-cache.elf)
3. [`cfg-nullable-candidate.elf`](../computability/cfg-nullable-candidate.elf)
4. [`cfg-nullable-saturate.elf`](../computability/cfg-nullable-saturate.elf)
5. [`cfg-nullable-inventory.elf`](../computability/cfg-nullable-inventory.elf)
6. [`cfg-nullable-correct.elf`](../computability/cfg-nullable-correct.elf)

Load these after the nullability signatures and
[`cfg-unit-language.elf`](../computability/cfg-unit-language.elf).

1. [`cfg-epsilon-edges.elf`](../computability/cfg-epsilon-edges.elf)
2. [`cfg-epsilon-rows.elf`](../computability/cfg-epsilon-rows.elf)
3. [`cfg-epsilon-normalize.elf`](../computability/cfg-epsilon-normalize.elf)
4. [`cfg-epsilon-correct.elf`](../computability/cfg-epsilon-correct.elf)
5. [`cfg-epsilon-language.elf`](../computability/cfg-epsilon-language.elf)
