# The Frattini quotient and generation

In a finite runtime group of order (p^e), with (p) prime, every
commutator and every (p)-th power belongs to the Frattini subgroup.
The proof checks these two properties in each maximal proper subgroup.
The cyclic presentation of a maximal quotient lets the proof track
exact exponents of power translates. Products add exponents. The two
multiplication orders therefore have the same exponent, and their
commutator factor belongs to the maximal subgroup. Taking a (p)-th
power multiplies the exponent by (p), which makes the translate
belong to the maximal subgroup.

- [Exact exponent arithmetic for power translates](../math/runtime-group-cyclic-coset-arithmetic.elf)
- [Commutator and power membership](../math/runtime-group-burnside-kernel.elf)
- [Frattini coset equivalence and quotient laws](../math/runtime-group-frattini-quotient.elf)

The quotient is presented by ambient representatives and a checked
coset equivalence. Conjugation preserves the Frattini subgroup, and
multiplication and inversion respect coset equivalence. The theorem
`rbb-frattini-coset-commutes` proves commutativity in the quotient.
`rbb-frattini-coset-exponent` proves that raising any quotient element
to the (p)-th power gives the identity, so its exponent divides (p).

`rbb-frattini-generation-lifts` proves that a subgroup meeting every
Frattini coset contains the whole group. If the subgroup were proper,
a maximal proper overgroup would contain it and the Frattini subgroup,
contradicting the coset coverage. The converse coverage theorem is
`rbb-coset-cover-of-full`. These generation statements apply to any
finite runtime group. [Generation lifting](../math/runtime-group-frattini-lifting.elf)

## Canonical representatives

The quotient also has a finite canonical presentation. Coset equality
is decided by computing the unique left multiplier between the two
ambient elements and checking its subgroup membership. The complete
finite partition supplies one representative per coset. Projection
identifies exactly the equivalent ambient labels.

The canonical product multiplies ambient representatives and projects
the result. Its commutativity and the identity projection of all
ambient (p)-th powers are checked in
[runtime-group-frattini-representative-laws.elf](../math/runtime-group-frattini-representative-laws.elf).
The transversal and projection are in
[runtime-group-frattini-representatives.elf](../math/runtime-group-frattini-representatives.elf).
