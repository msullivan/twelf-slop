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
