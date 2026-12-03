# Primitive roots at a runtime prime modulus

The prime-residue development uses natural representatives and
modulus-indexed congruence. It reuses the cyclicity argument through
runtime order certificates and the existing runtime polynomial root bound.

[Canonical enumeration](../math/prime-primitive-enumeration.elf) constructs
the distinct list of the `p − 1` nonzero residues, with both membership
directions. Fermat supplies `p − 1` as a common exponent. Conversely, the
root bound for `x^e − 1` shows that any positive common exponent `e` is
at least the length of the enumeration.

[Exact orders](../math/prime-primitive-orders.elf) computes the first
positive unit power from a given killing exponent and retains nonunit
certificates for all smaller positive exponents. Exact order divides
every killing exponent and is preserved by congruence of natural
representatives.

[Combining orders](../math/prime-primitive-order-combine.elf) realizes
the least common multiple of two orders by a canonical residue.
It extracts two coprime divisor orders, multiplies the corresponding
powers, and reduces the result modulo the original prime.
