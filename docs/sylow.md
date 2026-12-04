# Constructive Sylow existence for finite groups

For a prime (p) and an enumerated finite group of order (p^a m)
with (p
mid m), the checked theorem constructs a subgroup of order
exactly (p^a). The group interface supplies a duplicate-free finite
enumeration, closed functional multiplication, associativity, an
identity, and inverses.

[The Sylow theorem](../templates/group-sylow.gelf) computes a subset
of size (p^a) and its actual stabilizer under left translation. The
result includes the stabilizer as a duplicate-free list indexed by
(p^a). [The stabilizer interface](../templates/group-subset-stabilizer.gelf)
gives group inclusion and checks that the list contains the identity
and is closed under multiplication and inverse.

## Proof structure

1. [Finite-subset masks](../math/finite-subset-mask.elf) normalize
   duplicate-free subset lists in ambient group order and preserve
   their exact weight. [Left translation](../templates/group-subset-action.gelf)
   gives a total action on masks of any fixed weight.
2. [The binomial congruence](sylow-binomial.md) proves that the number
   (inom{p^a m}{p^a}) of these masks is prime-free. Their natural
   codes come from the checked fixed-weight rank bijection.
3. [The orbit partition](../templates/group-subset-partition.gelf)
   cuts the whole code domain into duplicate-free complete orbits.
   Their sizes sum to the binomial count. [Finite size selection](finite-size-selection.md)
   retrieves the position of an orbit whose size is not divisible by
   (p), and [the prime-free orbit theorem](../templates/group-sylow-prime-free-orbit.gelf)
   decodes its representative.
4. [Runtime orbit–stabilizer](group-subset-orbit.md) computes the orbit
   size times the stabilizer order as the group order. The final proof
   matches the local mask orbit and the global coded orbit by mutual
   inclusion, so their cardinalities agree.
5. [Evaluating the stabilizer at one selected point](../templates/group-subset-stabilizer-bound.gelf)
   embeds it into the subset. This bounds the stabilizer order above
   by (p^a). [The prime-free index criterion](../math/sylow-stabilizer-size.elf)
   gives the reverse bound: Bézout's identity cancels the prime-free
   orbit size, so (p^a) divides the positive stabilizer order.

[The checked (C_4) instance](../instances/group-sylow.elf.in)
constructs the full group as its Sylow (2)-subgroup. The theorem
takes an explicit factorization of the group order into the prime
power and the prime-free cofactor.
