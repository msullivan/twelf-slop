# Generic algebra and lattices

Binary operations are represented by LF graphs. For example, a term of
`mul X Y Z` witnesses that multiplying `X` by `Y` gives `Z`. Laws are
Twelf relations that take graph derivations as inputs and produce new
derivations as outputs. The Gelf header of each template gives the LF
types and metatheorem contracts for its parameters. Twelf checks totality
of the resulting proof in the concrete signature.

## Groups, rings, and fields

- [Monoid cancellation](../templates/monoid.gelf) proves that an element
  with a left inverse cancels on the left. It multiplies both products
  by the inverse, reassociates, and uses functionality of multiplication
  and the left identity law.
- [Group cancellation](../templates/group.gelf) supplies the monoid lemma
  with the left inverse of an arbitrary element. It produces equality
  of the right operands when the left factors and results agree. It
  also proves that a left inverse and a right inverse of the same
  element are equal, using associativity and both identity laws.
- [Ring annihilation](../templates/ring.gelf) proves that multiplying by
  zero on either side yields zero. Distributivity expresses each such
  product as its own sum with itself, so additive cancellation gives
  the result.
- [Field consequences](../templates/field.gelf) prove left cancellation
  of nonzero factors and that a nonzero witness for zero would force
  one to equal zero. The latter combines the inverse law with ring
  annihilation.

The templates expose the law fragments used by those consequences. They
place no obligations for unused laws on a Gelf caller. For example, the
group cancellation theorem uses a left inverse and the monoid lemma,
while the ring template uses additive cancellation, a right additive
identity, and both distributivity laws.

## Lattices

[Lattice order](../templates/lattice.gelf) defines the order by
`X ≤ Y` when the meet of `X` and `Y` is `X`. From functionality,
idempotence, commutativity, and associativity it proves reflexivity,
antisymmetry, and transitivity. For each computed meet it proves both
lower-bound conditions and that every common lower bound is below it.
The same construction applied to join gives the dual order and the
least-upper-bound property in that interpretation.

[Lattice duality](../templates/lattice-duality.gelf) uses both absorption
laws to convert between the meet order and reversed join order, in both
directions.

## Checked instance

[Algebra instance](../instances/algebra.elf.in) checks these templates
on the two-element field, with XOR for addition and AND for
multiplication. It also checks the two-element lattice, with AND for
meet and OR for join. The supplied laws check all finite cases, with
right distributivity derived from left distributivity and commutativity.
The field distinguishes zero and one by coverage of the equality family.

## Distributive lattices

[Dual distributivity](../templates/lattice-distributivity.gelf) uses
distributivity of meet over join to derive distributivity of join over
meet. For every derivation of `(x ∨ y) ∧ (x ∨ z)` and supplied inner
meet and join derivations, it constructs a derivation for `x ∨ (y ∧ z)`
with the same result. The proof applies the given distributive law
twice and uses absorption to remove redundant operands. The Boolean
instance checks the given law by eight cases, then specializes the
generic proof to obtain its dual.

## Product lattice

[Pairs](../templates/pair.gelf) represent a product carrier with
componentwise equality. The [product operation](../templates/lattice-product.gelf)
combines two semilattice operation graphs on that carrier. It inherits
functionality, idempotence, commutativity, and associativity from the
components. Each proof acts separately on the two component derivations.

The Boolean product instance forms a four-element lattice with
componentwise AND and OR. The lattice templates prove the greatest
lower bound and dual least upper bound properties. Componentwise
absorption identifies the two induced orders as converses.
