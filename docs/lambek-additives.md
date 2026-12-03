# Associative Lambek calculus with unit and additives

The extended calculus has product, both residuals, multiplicative unit
`1`, additive conjunction `&`, and additive disjunction `⊕`. Antecedents
are ordered. The context equations permit associativity and the insertion
or removal of empty contexts. The logical unit has its own right rule in
the empty antecedent and a left rule at a specified occurrence.

Both premises of additive conjunction right use the same antecedent.
Additive disjunction left replaces one occurrence by its left summand in
one premise and by its right summand in the other. One shared replacement
path fixes the same occurrence in both premises.

1. [Formulas and sequent rules](../logic/lambek-additives.elf)
2. [Identity expansion](../logic/lambek-additives-identity.elf)

`la-identity` constructs a cut-free proof of `A ⊢ A` for every formula
of the extended calculus. The proof uses only atomic identity.

3. [Context replacement and overlap](../logic/lambek-additives-context.elf)
4. [Cut admissibility](../logic/lambek-additives-cut.elf)

`la-cut` replaces any specified assumption of a cut-free consumer with a
cut-free producer of that assumption. The output is cut-free. The
algorithm handles context reshaping using the same replacement and
overlap argument as L*. The shared two-premise replacement carries the
ordered path through additive disjunction left. When the cut is
principal, conjunction left and disjunction right select the component
cut. A principal unit cut returns the unit-left premise up to a context
equation. A cut disjoint from disjunction left enters both premises.

5. [Cut elimination and executable examples](../logic/lambek-additives-eliminate.elf)

`la-eliminate` converts every closed derivation with general identity
and cut into a cut-free proof of the same sequent. Its induction replaces
general identity with identity expansion and uses admissibility at
each cut. `la-include` embeds a cut-free proof into the original
derivation judgment. The queries exercise all multiplicative principal
reductions, both selections for each binary additive, and a unit cut
that commutes through both disjoint disjunction-left premises.

## Conservativity over L*

Load [Conservativity](../logic/lambek-additives-conservative.elf) after
both the original [L* cut elimination](../logic/lambek-eliminate.elf)
and extended cut elimination.

The correspondences `la-old-form` and `la-old-context` preserve atom
labels, product, both residuals, antecedent tree structure, and empty
contexts. They have exactly one corresponding extended image per
legacy formula or context. On corresponding sequents,
`la-old-derivation-back` converts an extended derivation into a
cut-free L* proof, and `la-old-derivation-forward` converts an L*
derivation into a cut-free extended proof. The backward theorem covers
extended derivations that use units or additives as intermediate cut
formulas. In a cut-free proof of a corresponding sequent, the formulas
remain in the old language via rule inversion at each context
replacement. The checked example removes a cut on an additive
conjunction from a derivation with an atomic antecedent and succedent.

## Ordered antecedents for proof search

Load [flattening](../logic/lambek-additives-order.elf),
[ordered spans](../logic/lambek-additives-list-context.elf), and
[ordered proofs](../logic/lambek-additives-list-proof.elf) after
the extended proof judgments and context equations. The checked
translations identify cut-free tree proofs with proofs on exactly
their flattened, ordered antecedents. The disjunction-left rule
uses a single ordered span for both replacements and realizes them
back at a shared tree occurrence.

[Ordered splits](../logic/lambek-additives-search-splits.elf),
[left candidates](../logic/lambek-additives-search-left.elf),
[sequent candidates](../logic/lambek-additives-search-rules.elf), and
[weight](../logic/lambek-additives-search-weight.elf) load next, in
that order. Every cut-free proof exposes a backward candidate,
and its exact premises occur in the candidate enumeration.
Each premise strictly decreases the total number of binary
connectives and unit occurrences across the sequent. The additive
rules can share antecedents across two premises, so the decrease
is checked separately for each premise.

Load [the evaluator](../logic/lambek-additives-search-engine.elf),
[the decision theorem](../logic/lambek-additives-search-decision.elf),
and [the queries](../logic/lambek-additives-search-examples.elf) last.
The evaluator uses one unit of fuel beyond the sequent weight so it
can test premise-free rules at the leaves. It checks every finite
candidate list and records a failed premise for every candidate when
no proof is found.

`la-decide-flat` decides sequents on ordered lists.
`la-decide` accepts any closed tree antecedent and returns a cut-free
proof or a refutation for that same antecedent. `la-refute-deriv`
eliminates cuts from any purported counterexample and replays the
failure trace against the resulting cut-free proof. The queries
exercise both outcomes, including unit-left removal, a
disjunction-left split with a retained prefix, and failure of a
proof that would need to exchange two antecedent formulas.

## Exact search workload

[Exact counts](../logic/lambek-additives-search-count.elf) measures
actual evaluator runs. Every sequent call contributes one visit,
including the root and any zero-fuel call. Every enumerated rule
candidate inspected contributes one inspection. The evaluator is
eager, so the counts include unsuccessful branches and both
premises of binary rules, even when those premises are identical.
The metric excludes the cost of generating candidates and comparing
atom labels.

[The fuel recurrence](../logic/lambek-additives-search-envelope.elf)
uses the same bound as for the multiplicative calculus. If each
reached sequent enumerates at most B candidates, each exact count
is at most U(F,B) at fuel F, where U(0,B) = 1 and
U(F+1,B) = 1 + B(1 + 2U(F,B)). This counts all branches and uses the
fact that each candidate has at most two premises.

[Local candidate bounds](../logic/lambek-additives-search-local-cap.elf)
allow up to N+2 right candidates for an antecedent of length N.
At each nonempty suffix, the left-rule budget allows up to N+2
head choices and N+2 residual split probes when the suffix tail has
length N. Thus L(0) = 0, L(N+1) = L(N) + 2(N+2), and the whole
allowance is B(N) = N+2 + L(N), which evaluates to N²+4N+2.
Twelf uses the recurrence witnesses.

[Antecedent width](../logic/lambek-additives-search-width.elf) proves
that each premise adds at most one position. Therefore, for an
initial antecedent of length X and weight W, the [closed workload
theorem](../logic/lambek-additives-search-workload.elf) bounds both
exact counts by U(W+1,B) with B = B(X+W+1). It uses the actual
decision-fuel run and its initial weight proof. The exponential
corollary bounds each count by (1+3B)^(W+1).

Load these five workload files in the order above, after the
search declarations and the MALL count and exponential arithmetic.
The examples check that disjunction left on two identical atoms
takes three visits and three inspections, and that the corresponding
conjunction-left sequent takes three visits and four inspections.
