# The center of a finite group of prime-power order

The generic group interface has a duplicate-free finite enumeration,
an associative closed multiplication with a unique result, a unit,
and two-sided inverses. The checked theorem takes a prime (p) and
evidence that the group has order (p^e) for positive (e). It returns
a group element distinct from the identity whose products commute
with every enumerated group member.

[Conjugation](../templates/group-conjugation.gelf) is represented by the
equation (gx=yg). The template proves the identity and composition
laws and gives a total computation of the unique image (y).
[The center predicates](../templates/group-conjugation-center.gelf)
certify the commuting equations for each member of the group.
A central element is fixed by every conjugator, and a singleton
conjugacy class certifies centrality of its representative.

[The class-equation proof](../templates/group-class-equation.gelf)
uses the existing variable-size orbit partition and runtime
orbit–stabilizer theorems. Every orbit size divides the group order.
[The prime-power divisor lemma](../math/prime-power-divisor.elf) shows
that any such divisor greater than one is divisible by (p).
The class equation then splits the group order into the exact size
of the center and a multiple of (p).

| Theorem | Checked claim |
| --- | --- |
| `pg-class-equation-${mul}` | Returns a duplicate-free enumeration of central elements and the exact size split into central and noncentral elements. |
| `pg-center-coverage-read-${mul}` | Every central member of the group occurs in that enumeration. |
| `pg-nontrivial-center-${mul}` | For a positive prime-power order, constructs and certifies a nonidentity central element. |

The final witness uses divisibility of the center size by (p) and the
identity's presence in the center. A nonempty center of this size has
at least two elements.

The [checked C4 instance](../instances/group-conjugation.elf.in)
computes all four central elements in its class equation and exhibits
the element one as a nonidentity central witness for (p=2).
