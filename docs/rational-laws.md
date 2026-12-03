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
