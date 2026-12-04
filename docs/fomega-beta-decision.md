# Decidable beta conversion of closed Fω constructors

`fo-beta-conversion-decide` takes two closed constructors, their
declarative kinding derivations, and their denotations from scoped
first-order codes. It returns either a proof of the existing
`fo-conv` judgment or an inconvertibility certificate.
`fo-beta-inconvertible-refute` turns any proposed conversion of
the latter pair into a contradiction.

The algorithm selects full compatible β-steps throughout the type,
including under universal and type-lambda binders. Strong normalization
comes from a typed embedding into full STLC. The embedding translates
kinds into simple types and keeps the operands of arrows and universals
as arguments to closed erasing functions. Each Fω step maps to exactly
one STLC step within the appropriate operand. The bound is used to
normalize the original Fω constructors.

Scoped codes follow each reduction and retain binder kinds and variable
indices. After normalization, equal codes yield the same constructor
and give a common reduct. For disparate codes, the existing
confluence-based conversion theory implies equality of the two normal
forms from any purported conversion. The code denotation proofs then
give the contradiction. The examples exercise reduction under a
universal binder and distinguish both bound-variable indices and
binder kinds.

## Load order

After the existing STLC full strong normalization and scoped code
equality files, and the existing Fω core, parallel reduction, and
conversion files, load the following in order.

1. [Compatible beta reduction](../pl/fomega-full-beta.elf)
2. [Typed, step-preserving STLC embedding](../pl/fomega-stlc-embedding.elf)
3. [Strong normalization bounds](../pl/fomega-beta-bound.elf)
4. [Full redex selection and no-step refutation](../pl/fomega-beta-search.elf)
5. [Construction of normal forms](../pl/fomega-beta-normalize.elf)
6. [Uniqueness under conversion](../pl/fomega-beta-normal-unique.elf)
7. [Scoped codes and denotations](../pl/fomega-beta-codes.elf)
8. [Valid variable environments](../pl/fomega-beta-code-environment.elf)
9. [Weakening and substitution](../pl/fomega-beta-code-substitution.elf)
10. [Denotations preserved along reduction](../pl/fomega-beta-code-traces.elf)
11. [Exact code equality](../pl/fomega-beta-code-equality.elf)
12. [Conversion decision and refutation](../pl/fomega-beta-decision.elf)
13. [Executable queries](../pl/fomega-beta-decision-examples.elf)

## Open contexts

`fo-beta-conversion-decide-open` accepts two constructors with kinding
and scoped code denotations in a shared finite variable telescope. The
typed embedding pairs each free type variable with one STLC variable.
Open STLC normalization supplies accessibility without substituting
closed expressions for those variables. The final comparison uses the
same Fω scoped code denotations and preserves distinct variable
positions. Checked queries cover normalization to a free variable and
inconvertibility of two distinct free variables.

Load [the open decision](../pl/fomega-beta-open-decision.elf) after the
closed decision and `stlc-full-open-normalization.elf`.

## Closed input codes

`fo-beta-conversion-decide-codes` takes two first-order codes. Its
terminating input reader reconstructs their constructors, scoped
denotation proofs, and kinding proofs before invoking the closed
decision. Malformed constructor codes and ill-kinded denotations
fail input reconstruction. Inconvertibility is a separate decision
result for valid inputs. The decoder's completeness proof covers
every closed denotation with a valid kinding derivation.

Load [the closed input decoder](../pl/fomega-beta-code-input.elf) after
the closed decision and `fomega-algorithmic-kinding.elf`.
