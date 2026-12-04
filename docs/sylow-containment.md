# Sylow containment and conjugacy

Let (G) be an enumerated finite group of order (p^a m), where
(p) is prime and (p
mid m). The checked theorems take explicit
runtime subgroup certificates. These include a duplicate-free list,
its group inclusion, the identity, and multiplication and inverse
tables proving closure.

| Theorem | Checked result |
| --- | --- |
| `sc-sylow-containment-${mul}` | For a supplied Sylow subgroup (H) and any (p)-subgroup (P), constructs (g) with (Psubseteq gHg^{-1}). |
| `sc-sylow-conjugacy-${mul}` | For two supplied Sylow subgroups, constructs (g) and a conjugate image with membership inclusions in both directions. |
| `sc-sylow-extension-${mul}` | Given a (p)-subgroup, computes a Sylow subgroup and a conjugator witnessing the containment. |

The [runtime mask construction](../templates/sylow-subgroup-mask.gelf)
normalizes the enumeration of (H) to its mask and proves that its
computed stabilizer has exactly the members of (H). A translate of
the mask selects precisely a left coset. The
[runtime coset action](../templates/sylow-coset-space.gelf) is closed
under left translation. Orbit–stabilizer gives the exact index (m),
so it is prime-free.

The [fixed-point theorem](sylow-fixed-point.md) partitions the coset space
under the (p)-subgroup action. A coset orbit has size dividing the
(p)-subgroup order, so any nonsingleton size is divisible by (p).
Because the total is prime-free, a fixed coset exists.
[The fixed-coset bridge](../templates/sylow-fixed-coset.gelf) computes
(g^{-1}xgin H) for each (xin P), and it checks the converse from
conjugate inclusion to fixedness. [The conjugacy proof](../templates/sylow-conjugacy.gelf)
uses injectivity of conjugation and equality of subgroup orders to obtain
the reverse inclusion.

The [public composition](../templates/sylow-containment.gelf) uses the
[existence theorem](sylow.md) for the extension statement.
[The checked (C_4) instance](../instances/sylow-containment.elf.in)
tests subgroup normalization with reversed order and verifies the complete
extension and conjugacy interfaces.
