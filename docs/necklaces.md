# Binary necklaces

For every positive length `n`, `necklace-burnside` proves that the
number of rotation orbits is `(sum over 0 ≤ k < n of 2^gcd(n,k)) / n`.
The theorem constructs a full partition of the indexed binary words
and an exact multiplication witness for the division.

The coloring type in `math/necklace-word.elf` indexes each binary word by
its length. Position lookup is total at every in-bounds index and determines
a unique bit.

The shared cyclic-word template defines rotation by offset `k` for words of
positive length `n`. The bit at output position `i` comes from input
position ((i+k) mod n). Twelf checks that every offset gives a rotation,
that the result is unique, and that each output bit has the specified source.

The same template proves identity at offset zero, composition
by modular addition, equality for congruent offsets, and inversion at the
additive inverse of a canonical offset. The modular operations here work
for arbitrary positive `n`. The binary and natural-label instances
use the same proofs.
[Shared cyclic-word geometry](../templates/cyclic-word-geometry.gelf)

`math/necklace-color-count.elf` counts indexed binary words before
identifying rotations. The count starts at one for the empty word and
doubles with each added position. Ranking and unranking give a bijection
between words of each length and the natural indices below that count.

`math/necklace-uniform.elf` proves that a positive-length coloring
fixed by the one-position rotation has the same bit at every position.
Conversely, every uniform coloring is fixed by every rotation.
`math/necklace-coprime.elf` extends the characterization to every positive
offset coprime to the word length. Multiplying a fixing offset by its
modular inverse shows that the unit rotation fixes the word.

`neck-fixed-gcd` and `neck-gcd-fixed` prove that a rotation fixes a coloring exactly
when rotation by the gcd of the offset and the length fixes it. The
forward proof follows Euclid's algorithm on fixing offsets. For the
reverse direction, the offset is a multiple of the gcd.

`neck-periodic-fixed` and `neck-fixed-suffix-fill`
identify the colorings fixed by a block-length rotation with the
colorings obtained by repeating a block of that length. The block
length must be a positive divisor of the full length. The first block
of the repeated coloring recovers the input block.

`math/necklace-fixed-count.elf` gives an exact fixed-coloring count for
every positive length `n` and every natural offset `k`. Its ranking
and unranking relations give a checked bijection between colorings
fixed at offset `k` and indices below `2^gcd(n,k)`. The proofs
include both existence and uniqueness on each side of the bijection.

`math/necklace-fixed-rows.elf` computes the list of exact fixed-coloring
counts at every canonical offset and sums it in the finite-incidence
library's format. The sum is Burnside's numerator for cyclic binary
necklaces. The three-position instance also connects these generic
row weights to the original finite-action Burnside template.

`math/necklace-orbits.elf` proves that canonical rotation reachability
is reflexive, symmetric, and transitive at every positive length.
Its total decision procedure either finds a reaching offset or
checks that each canonical offset fails. The negative certificate
contradicts any reachability witness.

`math/necklace-indexed-action.elf` codes words by the natural numbers
below their binary cardinality and lifts rotations to an action on
those codes. The code translations are total and unique in both
directions. The coded action is total and functional, applies zero
as identity, and composes by modular addition.
`math/necklace-range.elf` constructs the finite-incidence library's
duplicate-free list of all natural codes below any given bound.

`math/necklace-fixed-codes.elf` translates gcd-block ranks into the
natural codes of exactly the fixed colorings. The translation is
injective and functional. `math/necklace-fixed-images.elf` uses it to
enumerate a duplicate-free list of all fixed codes.

`math/necklace-fixed-incidence.elf` builds the actual indicator row
for every cyclic offset. On entries carry a self-rotation witness.
Off entries carry a rotation witness and a distinct result code.
The proof matches the row count to the size of the duplicate-free
fixed image. `math/necklace-fixed-matrix.elf` combines these into the
full rectangular matrix for all canonical offsets and point codes,
with checked row weights and their sum.

`math/necklace-fibers.elf` proves the two directions of the map
between stabilizer offsets of a point and offsets taking that point
to a reachable target. Add a chosen reaching offset to translate
into the fiber, and subtract it to recover a stabilizer offset.
The inverse calculation preserves the original offset exactly.

The shared orbit template enumerates each action fiber, checks that
nonempty fibers have the stabilizer's cardinality, and deduplicates the
images to obtain the entire orbit. Orbit–stabilizer multiplies the two
cardinalities to obtain the cycle length. The template also cuts the
point enumeration into disjoint full orbits and verifies that the
remaining list stays closed under rotations.
[Shared orbit and stabilizer proofs](../templates/cyclic-action-orbits.gelf)

The fixed-incidence template counts each stabilizer as a matrix column
and proves that every orbit contributes one cycle length to the column
sum.
[Shared incidence count](../templates/cyclic-action-burnside.gelf)

`math/necklace-burnside.elf` counts the same fixed incidences by rows
and by columns. Each orbit contributes one group order to the column
total by orbit–stabilizer, while the row total is the sum of the
gcd-based weights. The checked query at length two gives three orbits
from the two fixed counts 2 and 4.

## Three-position cycle index

`instances/necklace-polya.elf.in` instantiates the finite-action
Burnside theorem for cyclic rotations of three binary positions. The
three offsets are added modulo three. The eight point codes represent
all indexed length-three binary words, and every action table entry
has a proof of the corresponding modular rotation.

The positional cycle certificate checks each successor and closing
edge. It also checks that the distinct cycles partition all three
positions. Offset zero has three singleton cycles. Offsets one and
two each have one cycle of length three. These are the three terms of
the cycle index `(x₁³ + 2x₃) / 3`.

The binary-word count for one label per cycle gives row weights
`8, 2, 2`. The checked `neck-c3-polya` query matches these weights
against the actual fixed-coloring counts. It obtains total weight
12 and four orbits by Burnside. The cycle-index certificate applies
to length three. The general Burnside theorem gives the orbit count for every positive
length via the fixed-count formula above.

## Arbitrary finite alphabets

For a duplicate-free alphabet of size `q`, `an-fixed-rank-build` and
`an-fixed-unrank` give a bijection between colorings of positive length
`n` fixed at offset `r` and the interval of size `q^gcd(n,r)`.
The rank is the tuple of letters assigned to the residue classes modulo
the gcd. A position has the letter at its class's representative in
the initial block. A checked example ranks a ternary coloring of length
four fixed at offset two among nine possibilities. At positive length, an empty alphabet gives zero fixed colorings and a
singleton alphabet gives one.
[Exact fixed-coloring ranks](../math/necklace-alphabet-fixed.elf)


`alphabet-necklace-burnside` uses the same orbit partition and incidence
count for all runtime alphabet sizes. It returns the actual row and
column incidence certificates, a partition into full rotation orbits, and
the exact identity
`number of orbits × n = Σ[0 ≤ r < n] q^gcd(n,r)`.
The ternary length-two example gives six orbits from row counts three
and nine. The empty and singleton alphabets give zero and one orbit,
respectively, at length two.
[Arbitrary-alphabet Burnside theorem and examples](../math/necklace-alphabet-burnside.elf)

## Prescribed color content

For a positive circle length `n` and a prescribed list of color counts
summing to `n`, an offset `r` has a repeating block of length
`g=gcd(n,r)`. Its cycle length is `L=n/g`. The histogram of the
full word is the histogram of the block multiplied by `L`.

`nc-fixed-count-build` checks the divisions of all prescribed counts
by `L`. A nonzero remainder identifies a letter count that rules out
every fixed coloring. Otherwise the quotient counts sum to `g` and
determine the exact multinomial fixed count. Ranking and unranking are
mutually unique. They correspond to ranking the first block and
repeating it.
[Prescribed-content fixed counts](../math/necklace-content-fixed.elf)

The length-four example at offset two has two fixed colorings with
content `[2,2,0]`, and none with content `[3,1]`.

`content-necklace-burnside` keeps the prescribed histogram as part of
the point enumeration. Every cyclic rotation preserves it. The theorem
constructs the exact fixed-incidence rows, compares their sum with the
stabilizer columns, and returns a complete orbit partition whose size
times the circle length equals that sum. The length-four example
`[2,2,0]` yields two necklaces from fixed counts `0,2,0,6` for offsets
`3,2,1,0`.
[Prescribed-content Burnside theorem and example](../math/necklace-content-burnside.elf) ·
[Shared ranked fixed-incidence proof](../templates/cyclic-ranked-fixed-incidence.gelf)
