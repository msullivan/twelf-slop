# Full compatible reduction for STLC

The relation `stlc-full-step` contracts applications of abstractions with any argument. It also contracts conditionals whose guard is a Boolean literal. The compatible closure reduces under lambda binders, in either side of an application, and in the guard or either branch of a conditional. The formalization uses the same syntax and typing as the [call-by-value development](stlc-normalization.md).

The preservation theorems cover open terms in a well-typed context. Every existing call-by-value step is also a full step. Full reduction can reduce inside an abstraction even when the call-by-value strategy regards it as a final value.

## Strong normalization

Every well-typed term is strongly normalizing. The theorem `stlc-full-strong-normalize` returns a height bound and an accessibility proof for a closed well-typed term. The theorem `stlc-full-strong-normalize-open` does the same for the original term in any finite well-typed variable context. The free variables remain variables. Its result erases the types and typing derivations from the input telescope and certifies the term under those binders.

The proof constructs a reducibility assertion by induction on typing. A reducible term is accessible, and a reducible function takes every reducible argument to a reducible application. The saturation lemma handles a stuck head, a beta redex, or a conditional at the head of an application spine. It analyzes contraction of the head, reduction inside the head, and reduction inside a spine argument. Accessibility of both branches is required even when the guard already selects one of them.

The reducibility assertions use first-order quantification over expressions, implication, and conjunction. Hereditary substitution checks the implication eliminations used in the proof. Normal atomic assertions supply concrete accessibility certificates. For open typing telescopes, the proof abstracts the context variables, applies the closed theorem, then inverts accessibility under each new lambda.

## Finite branching and accessibility

`stlc-full-enumerate` produces a finite list of one-step derivations for any expression in a context of variables. Every listed entry has the specified source and is a valid reduction derivation. The completeness theorem finds any given full reduction derivation in that list. Occurrences of a variable alone contribute no step. A reduction of an open lambda body is lifted to a reduction under that lambda.

An accessibility certificate at height `N` provides a smaller certificate for every immediate reduct. The length bound theorem proves that every finite full reduction from such a term has length strictly less than `N`. The normal form theorem chooses one path and returns a reduct with no full step. Both results consume the accessibility certificate supplied by strong normalization.

## Confluence and uniqueness

The theorem `stlc-full-confluence` joins any two finite full reduction paths with a common source, including raw terms with free variables. The proof uses the diamond property of parallel reduction and conversions between parallel paths and compatible full traces. Contraction of a beta redex commutes with parallel reduction of its body and argument by a checked substitution lemma. The proof also handles conditional contraction alongside reductions of the selected or discarded branch.

The theorem `stlc-full-normal-unique` proves that any two full normal forms reached from the same source are equal as LF expressions. Full normal forms cannot step, so both paths from the normal forms to their join have the same endpoints as their sources. The separate theorem `stlc-full-reduce-normal` uses strong normalization and preservation to construct a full normal form of the original type for any closed well-typed term.

## Load order

Load `math/nat.elf` and `pl/stlc.elf`, then these files in order. The open theorem also uses the typing telescope from [call-by-value normalization](stlc-normalization.md), so load that development before step 19.

1. [Full reduction and open preservation](../pl/stlc-full-reduction.elf)
2. [One-step enumeration](../pl/stlc-full-enumeration.elf)
3. [Completeness of enumeration](../pl/stlc-full-enumeration-complete.elf)
4. [Accessibility, path-length bound, and normal forms](../pl/stlc-full-accessibility.elf)
5. [Bound widening, common bounds for finite lists, and lifting accessibility through lambdas](../pl/stlc-full-accessibility-build.elf)
6. [Examples with reduction under a binder](../pl/stlc-full-examples.elf)
7. [First-class enumeration witnesses](../pl/stlc-full-enumeration-witness.elf)
8. [Accessibility of conditionals](../pl/stlc-full-accessibility-if.elf)
9. [Reduction through substitution and stability along traces](../pl/stlc-full-substitution.elf)
10. [Accessibility of a beta redex from its constituents and contractum](../pl/stlc-full-accessibility-beta.elf)
11. [Application spines and decomposition of full steps](../pl/stlc-full-spines.elf)
12. [Spine accessibility and decreasing ranks](../pl/stlc-full-accessibility-spines.elf)
13. [Head forms and transitions](../pl/stlc-full-saturation-head.elf)
14. [Saturation for full reduction](../pl/stlc-full-saturation.elf)
15. [First-order accessibility assertions](../pl/stlc-full-assertions.elf)
16. [Hereditary substitution for assertions](../pl/stlc-full-assertions-cut.elf)
17. [Saturated reducibility](../pl/stlc-full-reducibility.elf) and the [fundamental theorem](../pl/stlc-full-fundamental.elf)
18. [Extraction and closed strong normalization](../pl/stlc-full-strong-normalization.elf)
19. [Strong normalization for open typing telescopes](../pl/stlc-full-open-normalization.elf)
20. [Strong normalization queries](../pl/stlc-full-strong-examples.elf)
21. [Parallel reduction, substitution, and diamond](../pl/stlc-full-parallel.elf)
22. [Confluence, uniqueness, and existence of typed normal forms](../pl/stlc-full-confluence.elf)
23. [Queries for a beta and argument-reduction peak](../pl/stlc-full-confluence-examples.elf)
