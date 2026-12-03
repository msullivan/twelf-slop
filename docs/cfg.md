# Verified parsing for binary context-free grammars

The grammar has finitely many indexed nonterminals and a table of their
production rows. Each right-hand side is either a single terminal, 0 or 1,
or a pair of nonterminals. A grammar machine chooses a start row and says
whether the empty word belongs to its language. The empty-word option is
tested at the root. Every recursive production yields a nonempty word.
This models the optional start epsilon rule of Chomsky normal form as a
separate root case.

`cfg-language-parse` decides membership for every machine and binary word.
Its affirmative result contains a parse tree. Its negative result contains a
certificate that excludes every possible parse tree. The parser is a
memo-free search by span length. Each binary rule is tested against every
nonempty split, and each child span is shorter than its parent. It can repeat
work and makes no polynomial time claim. The formalization starts with
grammars presented in Chomsky normal form.

## Checked statements

Each totality declaration uses the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `cfg-cuts-build` | A nonempty word | A list of splits and its enumeration witness |
| `cfg-cut-find` | An enumeration witness and any valid nonempty split | Membership of the split in the enumerated list |
| `cfg-fit-split` | A split and evidence that the word fits a successor budget | Evidence that both parts fit the predecessor budget |
| `cfg-parse` | A square grammar table, a nonterminal in range, and a nonempty word | A derivation from that nonterminal or a rejection certificate |
| `cfg-reject-conflict` | A nonterminal rejection certificate and an alleged derivation | An inhabitant of the empty contradiction type |
| `cfg-language-parse` | A grammar machine and any binary word | Language membership or a rejection certificate, including the empty word case |
| `cfg-language-conflict` | A rejection certificate and an alleged language derivation | An inhabitant of the empty contradiction type |
| `cfg-language-complete` | A language derivation and an execution of the parser | A parser execution with an affirmative result |

Completeness uses the rejection evidence to rule out a negative result given
an independent derivation. Soundness is carried by the positive result's
index. A binary parse contains two child parses and a witness that their
yields concatenate to precisely the input word.

## Files

Load these after [`automata.elf`](../computability/automata.elf), which
supplies finite indices. The development also uses binary symbols and words
from [`regex.elf`](../computability/regex.elf) and Peano fuel from
[`nat.elf`](../math/nat.elf).

1. [`cfg.elf`](../computability/cfg.elf) gives grammars, splits and derivations.
2. [`cfg-splits.elf`](../computability/cfg-splits.elf) verifies the split enumeration and fuel bounds.
3. [`cfg-reject.elf`](../computability/cfg-reject.elf) checks rejection against arbitrary parse trees.
4. [`cfg-parser-results.elf`](../computability/cfg-parser-results.elf) combines certified alternatives.
5. [`cfg-parser.elf`](../computability/cfg-parser.elf) checks the total parser on nonempty spans.
6. [`cfg-language.elf`](../computability/cfg-language.elf) adds start symbols, empty-word handling, completeness, and executable examples.

The examples accept `100` from the left-recursive grammar
`A → AB | 1, B → 0`, reject `110`, and test both settings of the
empty-word flag. The `100` derivation uses a later split of the input.
