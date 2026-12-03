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
