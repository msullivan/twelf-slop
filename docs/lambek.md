# Associative Lambek calculus with cut elimination

The formalization uses the associative Lambek calculus `L*` over atoms,
product `A · B`, right residual `A / B`, and left residual `B \\ A`.
A sequent has an ordered antecedent and exactly one succedent. Antecedents
can be empty. The empty context is a structural identity, and formulas
have no unit connective.

Contexts are trees. Reassociation and insertion or removal of empty
contexts preserve their ordered leaf sequences. The flattening theorem
also goes in the other direction: two trees that flatten to the same
sequence are related by the structural equations. A checked example
rules out exchanging two distinct atoms by those equations.

The product right rule concatenates its premises' antecedents in order.
The right residual introduction discharges an argument on the right,
and the left residual introduction discharges it on the left. A residual
left rule places its argument antecedent on that same side of the
principal formula. Left rules and cut use an explicit path to the
subtree they replace.

## Checked results

All totality declarations use the empty LF world.

| Declaration | Inputs | Output |
| --- | --- | --- |
| `lb-identity` | Any formula | A cut-free proof of its identity sequent using only atomic identity |
| `lb-replace-eq-place` | A context equation and a formula occurrence replacement | The replacement at the transported occurrence and an equation between the resulting contexts |
| `lb-replace-overlap` | A formula replacement and a block replacement in the same context | A commuting pair of disjoint replacements or evidence that the formula lies inside the block |
| `lb-cut` | Two cut-free proofs and the cut-formula location in the consumer | A cut-free proof of the substituted sequent |
| `lb-eliminate` | Any derivation with cut and general identity | A cut-free derivation of the same sequent |
| `lb-include` | A cut-free proof | A derivation in the full calculus |
| `lb-flatten-preserve`, `lb-flatten-complete` | Context equality or equal flattened sequences | The corresponding equality in the other representation |
| `lb-order-no-swap` | An equation exchanging two distinct atom occurrences | An inhabitant of the empty contradiction type |

Cut admissibility proceeds lexicographically on the cut formula, producer,
consumer, and the phase that dispatches the remaining case. A nonprincipal
cut moves through the producer or consumer. In a principal product cut,
the two factors are cut separately. In either principal residual cut,
the operand is supplied to the residual right premise and the resulting
numerator is cut into the residual left continuation. Each principal
reduction uses smaller formulas. The queries exercise all three principal
reductions, including empty-context residual introductions.

## Load order

Load [`nat.elf`](../math/nat.elf) and then these signatures.

1. [`lambek.elf`](../logic/lambek.elf)
2. [`lambek-identity.elf`](../logic/lambek-identity.elf)
3. [`lambek-context.elf`](../logic/lambek-context.elf)
4. [`lambek-cut.elf`](../logic/lambek-cut.elf)
5. [`lambek-eliminate.elf`](../logic/lambek-eliminate.elf)
6. [`lambek-order.elf`](../logic/lambek-order.elf)

## Decidable ordered proof search

`lb-decide` takes a finite closed sequent in the original tree syntax
and returns a cut-free proof or a recursive refutation. `lb-decide-flat`
takes the exact ordered list of antecedent formulas directly. The
ordered list rules and the original cut-free tree rules prove the same
sequents after flattening.

Backward search enumerates every contiguous boundary for product right,
every occurrence for product left, and every contiguous operand on the
prescribed side of a residual. Empty operand segments are included. The
fuel is one plus the total number of logical connectives in the antecedent
and succedent. Each premise has strictly fewer connectives than its
conclusion. The extra fuel unit lets the search check atomic identity
when the connective count is zero.

Each failed branch records a failed premise. A purported proof determines
a branch in the exhaustive list, and the failed premise also appears
among its immediate subproofs. Replaying this argument at decreasing fuel
gives the refutation. `lb-refute-deriv` applies cut elimination first to
refute a derivation with cut or general identity.

The checked examples include empty antecedents, empty residual operands,
product decomposition, and order-sensitive positive and negative cases
for both residuals.

### Search load order

After the existing Lambek signatures and `math/euclid.elf`, load these
files in order.

1. [Ordered list splits and contiguous replacements](../logic/lambek-list-context.elf)
2. [Equivalence of list and tree proofs](../logic/lambek-list-proof.elf)
3. [Ordered split enumeration](../logic/lambek-search-splits.elf)
4. [Exhaustive left rules](../logic/lambek-search-left.elf)
5. [Exhaustive sequent choices](../logic/lambek-search-rules.elf)
6. [Strict connective decrease](../logic/lambek-search-weight.elf)
7. [Fuel-bounded search](../logic/lambek-search-engine.elf)
8. [Decision and refutation](../logic/lambek-search-decision.elf)
9. [Executable examples](../logic/lambek-search-examples.elf)

## Exact proof-search workload

Load [Exact workload counts](../logic/lambek-search-count.elf) after the
search engine and its dependencies. Given a closed execution witness,
`lb-count-search` returns separate counts of sequent visits and backward
rule candidates inspected. A visit includes the initial sequent and any
zero-fuel visit. A candidate contributes once at its parent sequent, and
each of its premises contributes recursively. The checker verifies that
the measurement covers all three kinds of search traces.

The search visits the premises of every enumerated candidate, even when
an earlier candidate succeeds. These counts measure the search tree.
Time spent enumerating options, comparing atom labels, or checking LF
terms is outside the metric. The examples count one visit and one
candidate for atomic identity, and one visit and zero candidates for
the empty antecedent with an atomic conclusion.

[The workload envelope](../logic/lambek-search-envelope.elf) loads after
exact counts and the MALL count-trace module. If a run carries a certificate
that each reached sequent enumerates at most B options, its visits and
candidate inspections are each bounded by U(F,B) at fuel F. The checked
recurrence is U(0,B) = 1 and U(F+1,B) = 1 + B(1 + 2U(F,B)). It uses at
most two premises per candidate. At decision fuel, F is one plus the
initial sequent's connective count.

[Local candidate bounds](../logic/lambek-search-local-cap.elf) loads after
the workload envelope. It counts the actual candidates produced by the
ordered enumeration. For an antecedent of length N, the left-candidate
allowance L starts at L(0) = 0 and satisfies
L(N+1) = L(N) + (N+1) + (N+2). The first increment covers rules at the
head of the current suffix. The second covers all split probes on that
suffix. Right conclusions add at most N+1 candidates, so the full
allowance is B(N) = N+1 + L(N).

[Premise width](../logic/lambek-search-width.elf) loads after the local
candidate bounds. It proves that every premise has at most one more
antecedent position than its conclusion. The proof uses lengths of
contiguous splits and the common outside context of a replacement.

[The closed search bound](../logic/lambek-search-workload.elf) loads last.
`lb-work-closed-bound` requires the actual search execution at decision
fuel and the initial connective count W. If the antecedent has X
formulas, every reached antecedent fits the uniform width ceiling
M = X+W+1. The theorem computes B = B(M) and returns exact visits V and
candidate inspections C with V ≤ U(W+1,B) and C ≤ U(W+1,B).
The quadratic recurrence for B(M) evaluates to M²+3M+1. This polynomial
form follows from the recurrence; the LF interface carries the
recurrence witnesses.

The examples check one visit and zero inspections for the empty
antecedent with an atomic conclusion, and seven visits and five
inspections for the product of two atoms from their two-formula
antecedent. The latter checks that the count includes the premises of
all three product-right splits, including the two unsuccessful ones.

The workload file also uses the MALL [exponential recurrence bound](../logic/linear-search-count-exponential.elf).
Given the recurrence witnesses and inequalities above, `lb-work-closed-power`
bounds both counts by (1+3B)^(W+1).
