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
