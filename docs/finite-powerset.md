# Fixed-width finite powerset lattices

`math/finite-iteration-powerset.elf` represents a subset of a
finite indexed universe by one membership bit per element. Inclusion
is pointwise implication. The file checks the cardinality rank used
by finite iteration.

`math/finite-powerset-lattice.elf` computes union, intersection, and
complement over that same universe. It proves the universal properties
of join and meet under inclusion, subset antisymmetry, both distributive
laws, and the complement laws. The De Morgan procedures construct
witnesses for both descriptions of the same set.

`fi-card-inclusion-exclusion` checks that the sum of the operand
cardinalities equals the sum of the union and intersection cardinalities
for arbitrary supplied construction witnesses. Complementary
cardinalities sum to the universe size.

Load the lattice file immediately after
`math/finite-iteration-powerset.elf`. Basic Boolean disjunction now
lives in that base bit-vector signature and is shared with the
three-vertex reachability example.

`math/finite-powerset-implication.elf` checks the right adjoint
to intersection. The implication from (A) to (B) is
(overline{A}\cup B), and (A\cap X\subseteq B) holds exactly when
(X\subseteq\overline{A}\cup B). The inclusion and residual decision
procedures return either an inclusion witness or a bounded index
that refutes it. In the residual case the returned index belongs
to both (A) and (X) and is absent from (B).

Load the implication file after
`math/finite-powerset-image-membership.elf`. A one-element query
checks the negative case and its exact counterexample.
