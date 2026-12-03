# Runtime quotients by normal subgroups

Let \(H\) and \(G\) be explicitly enumerated runtime subgroups of
the same finite ambient group, with \(H\subseteq G\). The quotient
construction works with those runtime lists. Normality is given by
`sp-normalizes-${mul}`, a table of conjugation witnesses showing that
every member of \(G\) conjugates every member of \(H\) into \(H\).

`rq-catalog-build-${mul}` partitions \(G\) into left cosets and
extracts exactly one representative of each coset. The length \(I\)
of this representative list comes with the exact equation
\(I\lvert H\rvert=\lvert G\rvert\). The projection sends an ambient
member to its representative and keeps the left-coset equation.
Equivalent inputs have equal representative labels.

`rq-representative-product-${mul}` proves that the product is
independent of both representatives. Normality moves an \(H\)-factor
past the other representative, so multiplying \(xh\) and \(yk\)
gives \((xy)(h'k)\) for another \(h'\in H\).
`rq-product-project-${mul}` proves that projection preserves products.
The quotient multiplication, identity, and inverse are total on the
catalog. Checked laws prove functionality, associativity, both
identity laws, and both inverse laws.
[Representative independence](../templates/group-runtime-quotient-congruence.gelf) ·
[Catalog and projection](../templates/group-runtime-quotient.gelf) ·
[Group laws](../templates/group-runtime-quotient-laws.gelf)

`rq-bounded-multiply-${mul}` accepts positions in the finite
representative list. It returns a position in that same list and the
representative-level multiplication witness. The checked index
uniqueness theorem identifies any two positions with the same
representative label.
[Bounded positions](../templates/group-runtime-quotient-bounded.gelf)

`rq-central-normal-job-${mul}` constructs normality when all subgroup
members have centrality certificates. The \(C_4/\{0,2\}\) query
computes two quotient representatives and checks that the nonidentity
coset squares to the identity and is its own inverse.
[Central subgroup bridge](../templates/group-runtime-quotient-center.gelf) ·
[Checked instance](../instances/group-runtime-quotient.elf.in)
