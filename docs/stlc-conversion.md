# Decidable STLC beta and Boolean conversion

The relation `stlc-full-convertible` is the reflexive, symmetric, and transitive closure of [full compatible reduction](stlc-full-reduction.md). The reduction rules contract beta redexes without a value restriction, contract Boolean conditionals, and apply under binders and throughout applications and conditionals.

`stlc-full-conversion-decide` takes typings of two closed terms and their denotations from well-scoped first-order codes. `stlc-full-conversion-decide-open` takes two denoted terms with typings in a shared finite variable telescope. Both return a conversion proof or an inconvertibility certificate. The open procedure leaves free variables as variables. It compares their positions in the shared environment, with a distinct level for each entry. Bound names are represented by de Bruijn indices. The terms can have different typing derivations, since the procedure compares expressions.

The procedure uses strong normalization to construct full normal forms of the two expressions. It carries each input's code to its reduct along the normalization trace. It then compares the resulting first-order codes. Equal codes denote the same normal form and give a conversion proof by joining the two traces. For unequal codes, the theorem `stlc-full-inconvertible-refute` turns any purported conversion into a contradiction. Confluence would imply equality of the two normal expressions, and injectivity of denotation in a valid variable environment would imply equality of their codes.

## Load order

After [full reduction, strong normalization, and confluence](stlc-full-reduction.md), load the following files in order.

1. [Scoped syntax and denotation](../pl/stlc-conversion-syntax.elf)
2. [Tagged variable environments](../pl/stlc-conversion-environment.elf)
3. [Weakening and substitution of denotations](../pl/stlc-conversion-substitution.elf)
4. [Denotations preserved along full traces](../pl/stlc-conversion-traces.elf)
5. [Decidable code equality](../pl/stlc-conversion-code-equality.elf)
6. [Functionality and injectivity of denotation](../pl/stlc-conversion-denotation-equality.elf)
7. [Convertibility and joinability](../pl/stlc-conversion-relation.elf)
8. [Conversion decision and refutation](../pl/stlc-conversion-decision.elf)
9. [Conversion in open contexts](../pl/stlc-conversion-open.elf)
10. [Positive and negative queries in both closed and open contexts](../pl/stlc-conversion-examples.elf)
