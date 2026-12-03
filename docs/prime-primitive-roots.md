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

[Primitive root construction](../math/prime-primitive-root.elf) folds the
order-LCM construction over the full nonzero enumeration. The realized
common exponent divides `p − 1` because the enumeration has Fermat
exponent `p − 1`. The root bound gives the reverse inequality. The
theorem `fp-primitive-root-build` returns a positive canonical residue
whose exact order is `p − 1`.

[The power permutation](../math/prime-primitive-powers.elf) constructs the
canonical powers with exponents from `0` through `p − 2`. Every power is
nonzero because a complementary power multiplies it to one. A collision
at two different bounded exponents would yield a smaller positive unit
power, so the finite map is injective. The checked square-map theorem
then gives a preimage for every nonzero residue. The main constructor is
`fp-primitive-root-complete`, with
`fp-primitive-power-find` for exponent lookup and
`fp-primitive-exponent-unique` for uniqueness.

Executable examples cover the full construction modulo two and the
power permutation of the certified order-two residue modulo three.
