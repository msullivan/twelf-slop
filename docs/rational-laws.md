# Equality and laws of fractions

Load [nat.elf](../math/nat.elf), [prime.elf](../math/prime.elf),
[euclid.elf](../math/euclid.elf), [int.elf](../math/int.elf), and
[rat.elf](../math/rat.elf) before
[rat-laws-int.elf](../math/rat-laws-int.elf) and
[rat-laws.elf](../math/rat-laws.elf). The proofs use Twelf totality over
closed derivations.

- `rat-eq-reflexive` produces a reflexive cross-product equality for any
  fraction. Together with `rat-eq-sym` and `rat-eq-trans`, it makes
  cross-product equality an equivalence relation. Transitivity
  multiplies through by the middle denominator, rearranges the factors,
  and cancels that positive denominator. Cancellation of positive
  natural products uses uniqueness of Euclidean division.
- `rat-mul-comm` reverses a product derivation while preserving its
  literal output fraction. `rat-mul-respects-left` and
  `rat-mul-respects-right` take cross-product equality of one operand
  and two multiplication derivations and prove cross-product equality
  of their results. The left proof compares products with four factors.
- `rat-add-negation` constructs an addition proof whose result is equal
  to zero for every negation witness. `rat-mul-inverse` constructs a
  multiplication proof whose result is equal to one for every
  reciprocal witness.
- `rat-add-comm` reverses an addition derivation while preserving its
  literal output fraction. `rat-add-respects-left` and
  `rat-add-respects-right` prove that addition respects cross-product
  equality in either operand. The proof scales each resulting numerator
  by the competing denominator, distributes over signed sums, and
  rearranges products to obtain equal operands for both sums.
  [rat-laws-add.elf](../math/rat-laws-add.elf) proves the required
  signed scaling and uniqueness laws and loads between the two files
  `rat-laws-int.elf` and `rat-laws.elf`.
- [rat-laws-field.elf](../math/rat-laws-field.elf) loads next. It proves
  both literal identities for addition and multiplication and literal
  associativity of multiplication. Every nonzero numerator gives a
  reciprocal. Nonzeroness and reciprocal results are invariant under
  fraction equality. Coverage proves that a nonzero numerator cannot be
  equal to zero and that zero and one are distinct.
- [rat-laws-assoc.elf](../math/rat-laws-assoc.elf) loads after the
  identities. It proves literal associativity of fraction addition.
  Signed addition associates by viewing its operands as differences of
  naturals and then associating each component.
- [rat-laws-distribute.elf](../math/rat-laws-distribute.elf) loads last.
  Its left and right distributivity theorems produce both factor
  products and their sum, with an equality proof to the original
  product of the sum. The denominators differ by a positive factor,
  so the result is stated as cross-product equality. This file also
  proves negation congruence and constructs a decision between
  zero-equivalence and nonzeroness for each closed fraction.

These laws give a commutative field on the equivalence classes of
unreduced fractions. The LF carrier still stores raw fractions.
Associativity, commutativity, and the identities preserve the literal
fraction where stated. Inverses and distributivity use cross-product
equality. The congruence theorems apply to any derivations, so the laws
on equivalence classes are independent of the chosen witnesses.

## Generic cancellation instance

[setoid-field.gelf](../templates/setoid-field.gelf) proves cancellation
of a nonzero left factor when two product results are equivalent.
Multiplication by a reciprocal turns each product into a result
equivalent to its right operand. The proof uses both multiplication
congruences to connect the results. It takes a reciprocal relation and
allows the reciprocal product to be equivalent to the unit, so the
carrier may store multiple representations of each field element.

[rational-field.elf.in](../instances/rational-field.elf.in) instantiates
that template with the checked rational laws. Load the generated
signature after `rat-laws-distribute.elf`.
`setoid-field-rat-mul-cancel-left` then checks that nonzero rational
factors can be cancelled from cross-equal products.
