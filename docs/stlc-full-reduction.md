# Full compatible reduction for STLC

The relation `stlc-full-step` contracts applications of abstractions with any argument. It also contracts conditionals whose guard is a Boolean literal. The compatible closure reduces under lambda binders, in either side of an application, and in the guard or either branch of a conditional. The formalization uses the same syntax and typing as the [call-by-value development](stlc-normalization.md).

The preservation theorems cover open terms in a well-typed context. Every existing call-by-value step is also a full step. Full reduction can reduce inside an abstraction even when the call-by-value strategy regards it as a final value.

## Finite branching and accessibility

`stlc-full-enumerate` produces a finite list of one-step derivations for any expression in a context of variables. Every listed entry has the specified source and is a valid reduction derivation. The completeness theorem finds any given full reduction derivation in that list. Occurrences of a variable alone contribute no step. A reduction of an open lambda body is lifted to a reduction under that lambda.

An accessibility certificate at height `N` provides a smaller certificate for every immediate reduct. The length bound theorem proves that every finite full reduction from such a term has length strictly less than `N`. The normal form theorem chooses one path and returns a reduct with no full step. Both results take accessibility as a hypothesis. A general construction of these certificates from STLC typing is still open in this development.

## Load order

Load `math/nat.elf` and `pl/stlc.elf`, then these files in order.

1. [Full reduction and open preservation](../pl/stlc-full-reduction.elf)
2. [One-step enumeration](../pl/stlc-full-enumeration.elf)
3. [Completeness of enumeration](../pl/stlc-full-enumeration-complete.elf)
4. [Accessibility, path-length bound, and normal forms](../pl/stlc-full-accessibility.elf)
5. [Bound widening, common bounds for finite lists, and lifting accessibility through lambdas](../pl/stlc-full-accessibility-build.elf)
6. [Examples with reduction under a binder](../pl/stlc-full-examples.elf)
