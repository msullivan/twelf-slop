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
