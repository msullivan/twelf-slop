# Prime-order groups are cyclic

The theorem `pc-prime-group-cyclic-${mul}` takes a proof that the size
of an enumerated finite group is the prime \(p\). It uses the checked
Cauchy theorem to find an element \(g\) of exact order \(p\), then
returns a duplicate-free window of the powers \(g^0,\ldots,g^{p-1}\).
A lookup with `pc-window-exponent-${mul}` retrieves an exponent
strictly below \(p\) and the corresponding power derivation for every
group element, using the returned embedding into the power window.

Equal powers at two different exponents below \(p\) would give a
smaller positive exponent whose power is the identity. The proof
cancels each common factor on the left with its inverse and invokes
the minimality theorem from Cauchy's exact-order certificate.
The window therefore has \(p\) distinct entries drawn from a group
of size \(p\). Equal-size inclusion proves that it covers the
original enumeration.

The current instance uses the \(C_4\) group table. Its query checks
the length-two window of the element of order two. The full generator
theorem is checked with its explicit prime-order hypothesis.
[Proof template](../templates/group-prime-cyclic.gelf) ·
[Checked instance](../instances/group-prime-cyclic.elf.in)

# Groups of prime-square order are abelian

The theorem `pq-abelian-${mul}` takes an enumerated group of order
\(p^2\) and two group members. It computes their common product and
returns multiplication derivations in both orders. The \(C_4\) query
checks the product of the members labelled 1 and 2.

The class equation certifies that the center has size divisible by
\(p\). It contains the identity, so its size is at least \(p\).
A conjugacy class with at least two members has size divisible by
\(p\), since its size divides \(p^2\). Orbit–stabilizer then bounds
the corresponding centralizer by \(p\). A noncentral member would
make this impossible. Its centralizer contains the whole center and
that member itself, distinct from every element of the center. The
proof builds the inclusion and compares the finite list lengths.
[Prime-square template](../templates/group-prime-square.gelf) ·
[Cardinality arithmetic](../math/prime-square-centralizer.elf)

# Central cosets

`cq-equivalent-${mul}` relates representatives \(x,y\) when
\(y=xz\) for some certified central \(z\). The quotient interface
checks reflexivity, symmetry, transitivity, and compatibility of the
relation with multiplication. It also proves that products and
inverses of central elements remain central.

`cc-central-cyclic-abelian-${mul}` takes a generator and a cover
giving, for every group member, a power of that generator times a
central element. It returns both orders of each multiplication with
a common result. The cover expresses cyclic generation modulo the
center through explicit witnesses.
[Central coset template](../templates/group-central-quotient.gelf) ·
[Cyclic quotient criterion](../templates/group-central-cyclic.gelf)
