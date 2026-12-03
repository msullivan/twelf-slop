# Work bound for eager MALL proof search

This bound applies to the [verified MALL decision procedure](linear-search.md).
It counts one event per sequent invocation, including invocations at zero
fuel, and one event per entry generated in a sequent's explicit branch
list. The evaluator scans every such entry and invokes itself on every
premise, even if an earlier branch already produced a proof. A premise
invocation contributes through its own sequent count.

The measure counts search-tree work and the size of each generated branch
list. Internal costs of constructing those lists, comparing atom names,
constructing proof certificates, and running the Twelf interpreter carry
their own costs. Contexts with identical formula weight can have
different tree shapes.

## Bounds

A context with `L` formula occurrences produces exactly `2^L` splits.
Empty leaves contribute one split each, and a join multiplies its
children's split counts. The occurrence enumerator produces exactly
`L` principal choices. Since `L ≤ W` for a context with formula weight
at most `W`, each generated branch list has at most
`B = W × 2^(W+1)` entries. The extra exponent step covers the two
alternatives of additive disjunction, including contexts with few
formula occurrences.

For a fixed branch cap `B`, define:

- `U(B, 0) = 1`
- `U(B, f+1) = 1 + B × (1 + 2 × U(B, f))`

Every branch has at most two premises. The checked weight-decrease lemma
keeps both child sequents within the original weight bound. The decision
uses fuel `W+1`, so the work is at most `U(B, W+1)`, which is at
most `(1 + 3B)^(W+1)`.

## Checked results

All totality declarations use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `ll-work-occ-enum-count` | A principal-occurrence enumeration and a context's leaf count | An exact count of the enumerated occurrences |
| `ll-work-split-enum-count` | A split enumeration and the formula-occurrence count | The split-list count and equality to the corresponding power of two |
| `ll-work-enum-bound` | An actual branch enumeration and a context-weight bound | Its exact size and evidence that the size is below the global branch cap |
| `ll-work-choice-weights` | A last-rule choice whose context meets the weight bound | The weights of all premises and the bound of two premises |
| `ll-work-measure-search` | An execution of the existing evaluator | Its exact count in this work model |
| `ll-work-decision-bound` | A context weight and an execution at the decision's prescribed fuel | The exact count and inequality against the work recurrence |
| `ll-work-decision-exponential` | The same execution and weight | The exact count and inequality against the closed exponential envelope |

The examples use the evaluator to obtain actual LF execution proofs.
The multiplicative false unit `⊥` takes three events. The sequent
`(1 ⊗ 1), ⊤` takes twelve events, including both tensor splits and the
closing additive true branch. Separate tests check four splits for a
context with two formula occurrences and the closed bound of one for the
empty context.

## Load order

Load these after
[`linear-search-complete.elf`](../logic/linear-search-complete.elf).

1. [`linear-search-count-arith.elf`](../logic/linear-search-count-arith.elf)
2. [`linear-search-count-occurrences.elf`](../logic/linear-search-count-occurrences.elf)
3. [`linear-search-count-splits.elf`](../logic/linear-search-count-splits.elf)
4. [`linear-search-count-branches.elf`](../logic/linear-search-count-branches.elf)
5. [`linear-search-count-trace.elf`](../logic/linear-search-count-trace.elf)
6. [`linear-search-count-complete.elf`](../logic/linear-search-count-complete.elf)
7. [`linear-search-count-measure.elf`](../logic/linear-search-count-measure.elf)
8. [`linear-search-count-exponential.elf`](../logic/linear-search-count-exponential.elf)
