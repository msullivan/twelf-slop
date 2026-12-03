# Constructive Sperner theorem

Load `sperner-chains.elf`, `sperner-extents.elf`, and
`sperner-middle.elf` after the finite counting signatures.
Subsets are fixed-length Boolean words with weight in their type.

The closed-world total `sp-class-build` assigns each subset a
chain label and a gap from the chain's top. The recursive split
gives each old chain a long extension and, when its span is
positive, a short extension. Prepending zero always enters the
long extension. Prepending one enters the long extension for the
old top member and the short extension for the other members.
`sp-class-unique` proves that the label and gap are unique.
`sp-class-comparable` orders same-label members by inclusion.

The closed-world total `sp-class-bounds` gives the rank interval
of a classified subset's chain. Its endpoints add to the carrier
size by `sp-extent-symmetric`, and `sp-extent-word` constructs a
member at every rank in the interval. At each rank its member is
unique by `sp-class-same-weight`. These judgments give a
symmetric chain decomposition represented by canonical labels
and rank intervals. `sp-class-middle` constructs the unique
member at the lower middle rank of any subset's chain.
[Classification](../math/sperner-chains.elf) ·
[Symmetric intervals](../math/sperner-extents.elf) ·
[Middle-rank witnesses](../math/sperner-middle.elf)

Load `sperner-families.elf` and `sperner-injection.elf` next.
A finite antichain is an indexed family with incomparable
members at distinct positions. The certificates accept explicit
pairwise non-inclusions and recognize every complete fixed-weight
level. `sp-full-level` enumerates that level by unranking the
finite ordinals from its Pascal count and certifies that the
resulting family is an antichain.

The closed-world total `sp-middle-injection` takes an antichain
and the lower middle binomial count. It returns an explicit finite
injection, assigning each family member the Pascal rank of its
chain's middle member. Equal codes give equal middle subsets and
therefore equal chain labels. Two antichain members in that chain
would be comparable, which contradicts distinct positions.
`sp-middle-bound` derives the cardinality bound.
[Fixed-weight families](../math/sperner-families.elf) ·
[Middle-level injection](../math/sperner-injection.elf)

Load `sperner.elf` for the final theorem. Given the size of the carrier,
`sp-solve` produces the complete lower middle level and its antichain
certificate. `sp-solved-witness` certifies that the rank is the floor
of half the dimension and that the family has the corresponding
binomial cardinality. `sp-solved-maximum` bounds the size of every
finite antichain supplied with a certificate. The file checks
counts of one, three, and six in dimensions zero, three, and four,
and a bound on a mixed-rank antichain in dimension three.
[Sperner theorem](../math/sperner.elf)
