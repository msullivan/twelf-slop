# Orbit–stabilizer for a runtime subset mask

Load the generated signature from
[group-subset-orbit.elf.in](../instances/group-subset-orbit.elf.in)
after the group subset action and its stabilizer, the finite-cut
counting lemmas, and the group conjugation support.

[Translation fibers](../templates/group-subset-translation-fibers.gelf)
certifies the fiber of each group element's image of a supplied
fixed-weight mask. If the elements G and H send the mask to the
same image, the witness for G inverse times H fixes the mask.
Conversely, multiplying G on the right by a stabilizer element
preserves its image. The resulting fiber enumerates exactly the
left translates of the distinct stabilizer elements, with the same
indexed cardinality.

[Runtime uniform classes](../templates/finite-runtime-classes.gelf)
uses the existing finite-cut partition argument with a runtime
parameter common to all equivalence classes. Here that parameter
contains the input mask and its computed stabilizer. Given uniform
class enumerations, it constructs a complete partition, its ordered
transversal, and the exact partition-size product.

[Orbit enumeration](../templates/group-subset-orbit-list.gelf) maps
the transversal to masks. `sy-orbit-calculate` takes only the mask
as input and produces the exact stabilizer and orbit lists with a
proof that their sizes multiply to the group size. If the stabilizer
is already available, `sy-orbit-size` reuses it. The orbit entries
carry distinctness evidence. `sy-orbit-origin` gives a group element
and action that produce any listed mask, and `sy-orbit-target`
gives the occurrence of any translation in the list.

The C4 instance checks the subset {0,2}. Its orbit is {0,2} and {1,3},
its stabilizer is {0,2}, and the exact size equation is 2 · 2 = 4.
It also checks that translation by 1 locates the second orbit position.
The adjacent pair {0,1} separately checks the full orbit size 4 and
a trivial stabilizer of size 1.
