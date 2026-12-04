# Length-indexed vectors

`templates/vec.gelf` is parameterized by an element type. It defines
empty vectors and cons, with the Peano length in the type. Concatenation
is total and produces a vector whose length is the sum of its inputs.

Lookup and point update take a natural index and a proof that it is
strictly below the vector's length. Lookup returns a unique element.
Update returns a unique vector of the same length. Reading the updated
index returns the replacement, while lookups before and after that index
retain their original values. Writing back the original value is an
identity update, and writing twice at one index gives the same result
as the second write alone.

`instances/collections.elf.in` checks lookup and update at the second
position of a length-two natural vector.

## Finite indices

[The shared finite-index type](../math/fin.elf) defines `fin N`. The
constructors `fin/z` and `fin/s` represent zero in a positive bound and
successor of an index in the preceding bound. `fin-nat` reads an index
as a natural with a strict bound. `fin-nat-build` constructs the index
from a bounded natural and supplies the readback derivation.

Load `math/nat.elf` and `math/fin.elf` before an instance of
[`vec-fin.gelf`](../templates/vec-fin.gelf). Instantiate it after
`vec.gelf` at the same element type. The closed-world total
`vec-lookup-fin-${el}` takes an index of type `fin N` and a vector of
length `N`, and returns the element at that position using the existing
bounded-natural lookup. `vec-lookup-fin-unique-${el}` proves that two
lookups return equal elements. The natural vector instance queries
lookup at the second position using `fin/s fin/z`.

## Further vector operations

Splitting takes a proof that the requested left and right lengths add
to the input length. It returns both vectors at those lengths and
a concatenation derivation that reconstructs the original vector.
The round-trip theorems prove that any split of a concatenation
at the original lengths recovers both parts and that concatenating
any split recovers the input.

The template also provides append-at-end and reversal. Reversal
constructs a vector of the same length, has a unique result, and
reverses back to its input. The natural-vector examples check
splitting into two singleton vectors and reversing a two-element vector.

Lookup on a concatenation preserves left indices and adds the left
length to every right index. Appending one last element preserves
all earlier lookups and puts the new element at the original
length. Reversal moves the element at index `i` to the index `j`
whose successor satisfies `i + (j + 1) = length`. The mirror-index
procedure computes that index from the original bound.

[Vector–list conversion](../templates/vec-list.gelf) connects the
ordinary list and length-indexed vector templates for a common element
type. It converts a vector to a list of exactly its indexed length and
a list to a vector at its computed or supplied length. The checked
round trips recover the original list or the original vector and its
index. Append derivations translate in both directions. A successful
list lookup translates to a vector lookup with an explicit bound, and
a bounded vector lookup translates to the same list lookup.

[The natural-number instance](../instances/vector-list.elf.in) checks
conversion at lengths zero and two and lookup at the second position.

## Contiguous slices

[The generic slice template](../templates/vec-slice.gelf) takes an
offset and width. Two ordered splits certify the prefix before the
slice and the suffix after it. The result is indexed by the requested
width and is unique for the same input and offset.

A slice lookup at local index `j` has the same value at source
index `offset+j`. Conversely, a source lookup at `offset+j`
gives that local lookup whenever `j` is within the slice.
[The natural-vector examples](../instances/vector-slices.elf.in)
check both directions for a singleton slice and exercise the
zero-width slice at the end.

`vec-slice-decide` takes numeric offsets and widths directly. It
returns a slice or certifies that the offset exceeds the vector
length or that the requested width exceeds the remaining length.
`vec-slice-reject-refutes` turns either rejection into a
contradiction with any purported slice of that offset and width.
`vec-slice-compose` combines two nested slices into one slice of
the original vector, with the sum of their offsets.

## Pointwise equality

[The pointwise template](../templates/vec-pointwise.gelf) gives a
finite certificate that the elements of two same-length vectors
agree at each position. It is equivalent to vector equality and
equates the results of any two bounded lookups at a matching index.
`vec-lookup-extensional` also derives vector equality directly
from an LF premise that equates every pair of such lookups.

## Indexed enumeration

[The generic enumeration](../templates/vec-enumerate.gelf) returns
an ordinary list of index–element pairs, with exactly as many
entries as the vector. The tags start at the supplied offset and
increase by one. Each bounded vector lookup corresponds to a list
lookup at the same position, and its tag is the sum of the offset
and position. Each listed pair gives the corresponding vector
lookup and bound.

[Forgetting all tags](../templates/vec-enumerate-list.gelf) gives
exactly the ordinary vector-to-list conversion.
[The natural instance](../instances/vector-enumeration.elf.in)
checks enumeration from a nonzero offset, both lookup directions,
projection back to ordinary elements, and the empty vector.

## Gather and permutation

[Gather](../templates/vec-gather.gelf) takes a vector of bounded
natural indices. The number of indices determines the output
length. Indices may repeat or omit source positions. The two
lookup theorems relate each output value to the index selected
at its position and to the corresponding source value.
Composing gathers is equivalent to first gathering the index
vectors and then gathering the source once.

[A permutation certificate](../math/vector-index-permutation.elf)
requires forward and inverse index vectors of the same length.
Gathering either index vector by the other must give the identity
indices. [Applying a permutation](../templates/vec-permute.gelf)
returns both the forward gather and a gather by the inverse that
recovers the exact input.

`vec-index-permutation-compose` computes the composed forward
index vector and the reverse-order composition of the inverse
indices. It certifies both inverse equations. The checked natural
examples exercise repeated-index gather, permutation by a swap,
and a three-cycle composed with its inverse.

## Inversions and parity

[Inversion counting](../math/vector-inversions.elf) computes the
number of positions `i < j` whose entries strictly decrease in a
natural index vector. Equal entries contribute zero. The count
is unique.

[The adjacent-swap theorem](../math/vector-inversion-swaps.elf)
proves the exact directed change. Swapping two increasing entries
adds one inversion, and swapping two decreasing entries subtracts
one. A retained prefix contributes the same count in both
orderings. [The parity theorem](../math/vector-inversion-parity.elf)
computes the unique parity and proves that either adjacent swap
flips it.

[Adjacent transpositions](../math/vector-inversion-permutations.elf)
also construct the actual gather certificate and its self-inverse
index permutation. The executable example takes the inversion
count from two to three by swapping the last two positions of
`[2,0,1]`.

[Swap sequences](../math/vector-inversion-sequences.elf) compose
these certificates into one permutation with a computed inverse.
A sequence from the identity has the same length parity as the
inversion count of its final index vector. Consequently any two
supplied sequences from the identity to the same endpoint have
the same parity. The example checks two and four swaps to the
same three-cycle.

[Adjacent transposition generation](../math/vector-permutation-generation.elf)
computes a path from the identity to every certified index permutation.
It swaps strict adjacent descents until the vector is increasing.
Injectivity excludes equal neighbors, and an increasing vector of
length `n` with indices bounded by `n` is the identity. The computed
path has exactly as many swaps as the original vector has inversions.

[Parity under composition](../math/vector-permutation-parity.elf)
proves that the inversion parity of `A[B[j]]` is the exclusive or of
the inversion parities of the two certified permutations. Each swap in
the generated path to `B` induces one swap of the values gathered from
`A`. Concatenating the path to `A` with that induced path shows why the
parities add modulo two. The examples generate a two-swap path to a
three-cycle and compose two odd transpositions to obtain an even identity.

## Cycle decomposition

[Cycle decomposition](../math/vector-permutation-cycles.elf) follows
successor lookups to partition the bounded domain of any certified index
permutation. Each returned nonempty list is duplicate-free. The vector
maps each point to the next and the last point back to the first.
`pc-decomposition-locate` and `pc-decomposition-origin` certify exact
coverage of the original domain. `pc-decomposition-disjoint` certifies
that the first cycle and any later cycle have no common point. The same
lemma applies to each recursive suffix of the decomposition.

During a walk, [live successor tables](../math/vector-permutation-cycle-frontier.elf)
track the still-available targets and the start point. Permutation
injectivity lets the walk remove a target once its predecessor has
been recorded. When the walk returns to the start, the remaining
points form a closed domain for the next cycle. Examples check a
three-cycle and the empty permutation.

[Cycle length tallying](../math/vector-permutation-cycle-lengths.elf)
computes the list of positive cycle lengths, the cycle count `c`, and
the sum `e` of the lengths minus one per cycle. It certifies the exact
equation `n = c + e`. The tally queries cover one three-cycle and the
three singleton cycles of the identity.

[Inversion and conjugation](../math/vector-permutation-conjugation-parity.elf)
preserve inversion parity. The conjugation procedure computes the
relabeled permutation, its inverse, both composition gathers, and
matching parity witnesses for the original and conjugate.

[Contiguous cycle blocks](../math/vector-permutation-block-parity.elf)
have inversion parity equal to the parity of the length tally `e`.
The input describes each successive block of the identity and its
one-place cyclic shift. The proof constructs a path of exactly `e`
adjacent swaps. The example rotates the two-point prefix of the
three-point identity and obtains odd parity.

[Cycle sign](../math/vector-permutation-cycle-normal.elf) proves the
formula for every certified permutation. If its domain has size `n` and
its decomposition has `c` cycles including singletons, its inversion
parity is the parity of `n − c`. Equivalently, the sign is
`(−1)^(n − c)`. The checked theorem also accepts a supplied decomposition
of the canonical domain.

The proof [flattens the cycles](../math/vector-permutation-cycle-order.elf)
in traversal order, [certifies that order as an invertible relabeling](../math/vector-permutation-relabel.elf),
and proves that relabeling conjugates the permutation to contiguous
block rotations of the same lengths. The exact adjacent-swap count
for that conjugate provides the parity. The examples check a
three-cycle, a fixed point with a transposition, and the empty permutation.

## Permutation powers and periods

[Point iteration](../math/vector-permutation-powers.elf) computes exactly
the image of a bounded index under a certified permutation power.
[Modular cycle positions](../math/vector-permutation-cycle-periods.elf)
show that applying an exponent `k` at coordinate `i` reaches coordinate
`(i + k) mod m` in a cycle of length `m`. Any supplied iteration
at that source and exponent agrees with the modular position.

[The period equivalence](../math/vector-permutation-period-iff.elf)
proves that an exponent fixes every point of a supplied decomposition
if and only if every length in its checked cycle tally divides the
exponent. Necessity reads the return to the first point of each
duplicate-free cycle. Sufficiency extends a complete circuit to any
multiple and transports its return along the cycle to every point.

[Cycle lengths and order](../math/vector-permutation-lcm.elf) compute
the positive least common multiple of the cycle lengths. The empty
least common multiple is one. The checked order divides every return
exponent, and every multiple of it is a return exponent.

[Whole-vector powers](../math/vector-permutation-vector-power.elf)
compute a certified permutation by repeated composition and give its
exact action on each point. `po-vector-order` produces a powering trace
to the identity at the least common multiple.
`po-vector-identity-factor` and `po-vector-factor-identity` prove the
identity criterion in both directions for any vector-power trace.
`po-vector-identity-least` gives the lower bound on every positive
identity exponent. Checked examples cover order one for the empty
permutation, order six for disjoint cycles of lengths three and two,
and a modular wrap from a nonzero coordinate.

## Cycles of permutation powers

[Cycle quotients](../math/vector-permutation-power-cycle-arith.elf)
compute the positive gcd `g = gcd(m, k)` and the positive quotient
`u = m/g` for a positive cycle length `m` and any power exponent
`k`, including zero. They prove `m | t*k` if and only if `u | t`.

[Exact powered orbit size](../math/vector-permutation-power-orbit-size.elf)
applies this arithmetic to any position of a duplicate-free original
cycle. A return under `t` applications of the powered permutation
occurs exactly when `u` divides `t`. Thus each original point has
least positive return exponent `u` under the power.

[Cycle refinement](../math/vector-permutation-power-cycle-count.elf)
constructs the powered permutation and, for each original cycle of
length `m`, decomposes exactly its points into `g` disjoint powered
cycles of length `u`. The proof constructs the restricted successor
table using modular cycle positions, verifies every new cycle length
using its exact return exponents, and obtains the count by cancellation
from `m = g*u`. Checked examples include the fourth power of a six-cycle
giving two three-cycles, the zeroth power giving six singleton cycles,
and different refinements of two disjoint original cycles.

## Cycle types and conjugacy

[Ordered cycle types](../math/vector-permutation-cycle-conjugacy.elf)
give a constructive conjugacy theorem. Two decompositions of finite
permutations on canonical domains with the same ordered length tally
normalize to the same block rotation. The theorem composes the two
relabelings to compute a conjugator and its inverse. It verifies the
equation `G[A[j]] = A[F[j]]` by two gathers with the same result.
An executable example constructs a conjugator between a three-cycle
and its inverse.

[Reordering cycle types](../math/vector-permutation-cycle-reorder.elf)
extends conjugator construction to equal multisets of cycle lengths.
A matching certificate selects one occurrence at a time, including
repeated lengths. The construction moves the corresponding whole
cycle by exchanging its cut with earlier cuts. The reordered
decomposition covers the exact same source domain. An executable
example matches the length lists `[3,2]` and `[2,3]`.

[Transporting cycles through a conjugator](../math/vector-permutation-cycle-transport.elf)
preserves each successor edge, exact cut, and ordered length tally.
The transported domain and the original canonical range contain
exactly the same points.

[Matching cycle tallies](../math/vector-permutation-cycle-matching.elf)
proves that any two decompositions of the same permutation on the
same duplicate-free point set have equal length multisets. A shared
point forces two cycles to have the same members and length. After
matching such a pair, their cuts leave equivalent remaining domains.
Together with transport, `ct-conjugacy-cycle-type` computes a multiset
matching from a certified conjugator and arbitrary supplied canonical
decompositions. The mixed-cycle example checks both directions for
decompositions with different length orders.

## Centralizer action on cycles

[A commuting relabeling](../math/vector-permutation-centralizer-action.elf)
sends each cycle onto a specific same-length cycle. Its action within
that cycle is determined by the image of the first label. If that image
has coordinate `r`, the image of coordinate `i` has coordinate
`(r + i) mod m` for cycle length `m`.

[Rotating a cycle to a chosen coordinate](../math/vector-permutation-centralizer-rotations.elf)
builds a cycle starting at that label. It preserves duplicate-freeness,
the source domain of the cut, and its exact remainder. The example
checks the rotation by one of a three-cycle.

[Simultaneous cycle choices](../math/vector-permutation-centralizer-choices.elf)
allow a target cycle occurrence of the same length and any bounded
rotation to be selected for each source cycle, using every target cycle
once. Every such plan produces a certified commuting permutation that
maps the original traversal elementwise onto the chosen cycle order
and rotations. A query realizes the one-step plan on a three-cycle.

[The centralizer of a single full-domain cycle](../math/vector-permutation-centralizer-single.elf)
has exactly `m` elements for a cycle of length `m`. The checked ranking
maps a commuting permutation to the coordinate of its representative's
image. Every bounded coordinate gives a certified commuting permutation,
the coordinate of a given permutation is unique, and two permutations
with the same coordinate have equal forward vectors. A query ranks and
unranks the inverse of a three-cycle at coordinate two.

[Plan cardinality](../math/vector-permutation-centralizer-rank.elf)
ranks and unranks the simultaneous choices exactly. The checked
recurrence multiplies each cycle's length by the remaining multiplicity
of that length, then multiplies those factors over the source cycles.
Grouping a length `m` of multiplicity `a` gives the factor
`m^a a!`. Equal ranks specify equal choices, and the rank does not
depend on bound witnesses. The two-transposition example checks all
eight slots through their cardinality and decodes the last rank as
exchanging the two cycles and rotating both.

[Exact centralizer cardinality](../math/vector-permutation-centralizer-cardinality.elf)
proves a bijection between bounded ranks below the multiplicity product
and the certified commuting permutations of an arbitrary finite
permutation. The two directions use [cataloged target cycles](../math/vector-permutation-centralizer-catalog.elf)
and the [representative images](../math/vector-permutation-centralizer-correspondence.elf)
of each plan and each commuter. [Uniqueness](../math/vector-permutation-centralizer-unique.elf)
shows that these images specify both the plan and the commuting
permutation. The executable two-transposition example computes a
centralizer of size eight and checks that its last rank recovers
the commuting vector `[3,2,1,0]` in both directions.

## Factorial ranks and conjugacy classes

[Factorial ranking](../math/vector-permutation-factorial-rank.elf)
gives an exact bijection between bounded ranks below `n!` and
certified permutations on `n` points. [The ordinal encoding](../math/vector-permutation-factorial-encoding.elf)
translates natural-index gathers into bounded map sections and
constructs both inverse gathers for every injective ordinal endomap.
The ranks are unique in both directions. An executable query ranks
a three-cycle below six and decodes its original vector.

[Conjugation](../math/vector-permutation-conjugacy-action.elf) computes a
certified result and its unique factorial rank for each ranked
conjugator. [Conjugacy class enumeration](../math/vector-permutation-conjugacy-enumeration.elf)
tabulates those images and removes duplicates. It ranks and unranks
exactly the conjugates, with uniqueness in both directions. Ranking
takes a certified conjugator, and unranking returns one. A query checks
the three-cycle's two-member class and its first rank.

[Conjugation fibers](../math/vector-permutation-conjugacy-fibers.elf)
filter the ranked actor table by a fixed image.
[Translation by a representative conjugator](../math/vector-permutation-conjugacy-translation.elf)
identifies each reached fiber with the ranked centralizer of the
original permutation. The inverse translation recovers every actor
of the fiber, and left cancellation preserves distinctness.

[Exact class cardinality](../math/vector-permutation-conjugacy-cardinality.elf)
counts the same incidences by actors and by class members. It supplies
a natural multiplication witness for
`class size × centralizer size = n!`. Combined with the centralizer
multiplicity product, this gives `n! / ∏ₘ m^{aₘ} aₘ!` for the class
size, where `aₘ` counts the cycles of length `m`. Queries check
`2 × 3 = 6` for a three-cycle and `1 × 1 = 1` for the empty permutation.

### Involutions

`math/vector-permutation-involutions.elf` defines an involution by
`iv-square`. It supplies both an identity vector and a gather witness
that applying the same index vector twice yields that identity.
`iv-square-permutation` extracts the resulting permutation certificate
with the index vector itself as inverse.

For any supplied certified canonical cycle decomposition of a finite
index permutation, `iv-involution-short` proves that an involution has
only cycles of length one or two. Conversely, `iv-short-involution`
constructs the square-to-identity witness from a certificate that every
length in that decomposition is one or two. The empty permutation is
included, with the empty length sequence.

`math/vector-involution-matching.elf` uses a list of domain labels to
represent an involution as a matching. The first label is either fixed
or paired with a chosen position in the tail, and the recursion removes
the chosen labels. On a distinct domain these choices encode fixed
points and unordered pairs. The checked recurrence is
`I(0) = I(1) = 1` and
`I(n+2) = I(n+1) + (n+1) I(n)`.
For any supplied recurrence certificate, `iv-rank` and `iv-unrank`
give an exact bijection between matchings on the supplied domain and
bounded ordinals. `iv-ranked-functional` and `iv-ranked-injective`
prove uniqueness in both directions.

`math/vector-involution-encoding.elf` extracts a matching from a
square-to-identity index vector. It checks the lookup for each fixed
point and both directions of each pair.
`math/vector-involution-decoding.elf` tabulates the matching on the
canonical index domain and proves that gathering the resulting vector
by itself yields the identity.

`math/vector-involution-rank.elf` establishes the exact count for
concrete square-to-identity index vectors. For a canonical domain and
a certificate of `I(n)`, `iv-vector-rank` assigns a bounded ordinal to
any involution, and `iv-vector-unrank` returns an involution for every
bounded ordinal. The checked functionality and injectivity lemmas
prove both directions of uniqueness. The examples check the empty
domain and the size-three count of four, including encoding and
decoding the swap of positions zero and one.

### Perfect matchings and fixed-point-free involutions

`math/vector-perfect-matching.elf` restricts the matching syntax to pairs.
`ip-matching-domain` extracts a proof that its domain size is twice the
number of pairs. `ip-count-build` computes the exact matching count by
`P(0) = 1` and `P(2k+2) = (2k+1) P(2k)`. Thus the count on `2k` labels
is `(2k−1)!!`, with empty product one. `ip-rank` and `ip-unrank`
construct both directions of the bijection with bounded ordinals, and
the functionality and injectivity theorems establish uniqueness.

`math/vector-perfect-involution.elf` identifies these matchings with
square-to-identity vectors having no fixed points. The no-fixed-point
table gives a lookup and a distinctness witness for every point in the
canonical domain. The encoding retains the actual vector edges, and
decoding gives the square certificate and the full no-fixed-point table.

`math/vector-perfect-involution-rank.elf` lifts the exact ranking and
both uniqueness results to these vectors. Odd canonical domains admit
no fixed-point-free involution. The examples check the empty domain and
the three possible pairings on four points, with a round trip at the
last rank.

### Involutions with a prescribed number of transpositions

`math/vector-involution-support.elf` counts the pairs of an involution
matching explicitly. The support factorization removes fixed points and
represents the remaining labels by a mask in the original domain order.
`it-factor-build` gives the selected support of size twice the number of
pairs and a perfect matching on it. `it-factor-invert` reconstructs the
whole matching by restoring fixed points at the unselected labels.

`math/vector-involution-support-unique.elf` proves that a matching
determines its selected support and pairing uniquely. It also proves that
the selected support and pairing determine a unique whole matching.
`math/vector-involution-transposition-rank.elf` ranks the support mask
in the binomial interval and the pairing in the perfect-matching interval,
then packs the two ranks. The exact count is
`binom(n, 2k) × (2k−1)!!`, using empty product one. It is zero when the
support size exceeds `n`.

`math/vector-involution-transpositions.elf` lifts the rank and unrank
theorems, functionality, and injectivity to concrete index vectors.
The transposition tally counts the paired cases of the vector's matching
on the canonical domain and is unique. The examples check the six
single transpositions on four points, including a round trip for the
swap of zero and one, and the zero count for two transpositions on
three points.

### Derangements

`math/vector-derangement-code.elf` defines predecessor codes for
derangements. For a nonempty domain, choose a predecessor of the first
point. If the two points form a two-cycle, remove both. Otherwise delete
the first point, leaving an insertion position after that predecessor.
The checked recurrence is `D(0) = 1`, `D(1) = 0`, and
`D(n+2) = (n+1) (D(n+1) + D(n))`. The code ranks and unranks every
ordinal below this count and proves uniqueness in both directions.

`math/vector-derangement-deletions.elf` synchronizes deletion and
insertion across the source and image rows of a permutation table.
`math/vector-derangement-table.elf` proves that predecessor codes
translate to and from exhaustive permutation tables whose corresponding
source and image labels differ at every position.

`math/vector-derangement-vector.elf` moves between those tables and
concrete finite index permutations. Table decoding composes the image
order with the inverse source order, and checks that every resulting
vector lookup matches the table.

`math/vector-derangement-table-unique.elf` proves that a predecessor code
and its image table determine one another on a distinct domain.
`math/vector-derangement-rank.elf` gives a rank/unrank bijection for
concrete derangement vectors on the canonical domain. The examples
check counts one, zero, two, and nine on domains of size zero, one,
three, and four, respectively. The three-point cycle and the four-point
pair of swaps exercise both recurrence branches.

### Fixed-point distribution

`math/vector-fixed-point-masks.elf` splits any table of source labels and
image labels into equal entries and the residual unequal entries. The
mask records exactly the fixed labels in domain order, and its complement
retains the moved labels in the same order. The split can be reversed
from the mask and a residual table with no equal entries.
`math/vector-fixed-point-cuts.elf` checks that removing the fixed labels
from both sides preserves the residual permutation. Reinserting them
preserves a permutation of the full domain.

`math/vector-fixed-point-unique.elf` proves that a full image table
determines its mask and complementary table, and that they determine
the full image table. `math/vector-fixed-point-rank.elf` pairs the
binomial ordinal of the fixed mask with the derangement ordinal of the
remaining entries. For a domain of size `n` and exactly `k` fixed points,
the rank interval has size `binom(n,k) D(n−k)`. An oversized `k` has a
zero binomial factor.

`math/vector-fixed-point-distribution.elf` computes each concrete
permutation's unique fixed-point tally and lifts the rank and unrank
bijection to index vectors, with certified inverses. Examples check
that four-point permutations with exactly one or two fixed points have
counts eight and six, respectively. Exactly three and five give count
zero, and exactly four gives count one.

#### Alternating factorial formula

`math/vector-derangement-unit-recurrence.elf` derives
`D(n) = n D(n−1) + (−1)^n` from the checked predecessor recurrence.
It expresses the signed unit using a successor on the appropriate side
of a natural equality.

`math/vector-derangement-factorial-terms.elf` constructs the entire
ordered list of terms `(−1)^j n!/j!` for `j = 0, …, n`, with an exact
multiplication certificate for each division. For its positive subtotal
`P` and the magnitude `Q` of its negative subtotal,
`math/vector-derangement-factorial-sum.elf` proves `P = D(n) + Q`.

`math/vector-derangement-factorial-formula.elf` identifies that result
with the size of the zero-fixed-point rank interval. The executable
three-point example checks all four terms, `6, −6, 3, −1`, and the
subtotals nine and seven. The empty-domain example checks the single
positive term one.

#### Sum of the fixed-point classes

`math/vector-rencontres-ranks.elf` concatenates the rank intervals
for exactly zero through exactly `n` fixed points, in that order.
Ranking uses the uniquely computed tally to select the interval, and
unranking recovers both the interval and the local rank. The
development proves functionality and injectivity of the combined rank.

`math/vector-rencontres-cardinality.elf` compares the combined interval
with the previously checked factorial interval. Both directions decode
and rerank the same permutation. The finite comparison is tabulated and
proved injective and surjective, yielding
`Σ_{k=0}^n binom(n,k) D(n−k) = n!` as an equality of naturals.
The executable examples check the empty domain and the sum of six on
three labels.

### Permutations consisting of one cycle

`math/vector-one-cycle-orders.elf` represents a single cycle by a
traversal beginning at the greatest label, visiting each lower label
exactly once, and closing at its start. Any ordering of the lower
labels gives a certified concrete index permutation with that cycle.
The checked traversal also yields a disjoint cycle decomposition
with exactly one component.

`math/vector-one-cycle-uniqueness.elf` proves that the canonical
anchor determines the traversal of a given permutation and that the
exhaustive traversal determines the permutation.
`math/vector-one-cycle-rank.elf` identifies permutations consisting of
one cycle on `n+1` labels with the factorial rank interval for ordering
the other `n` labels. Ranking and unranking are checked, along with
uniqueness in both directions. The examples check the singleton and the
two possible cycles on three labels, with a round trip at rank zero.

`math/vector-one-cycle-decision.elf` follows the anchor cycle of any
certified permutation on a nonempty canonical domain. The result gives
either an exhaustive traversal or a nonempty closed complement.
`oc-other-refutes` rules out an exhaustive traversal in the latter case.
`oc-vector-rank-decide` uses this decision to give the cycle rank
directly for a qualifying permutation. The three-label example checks
both the identity and a directed three-cycle.

### Unsigned Stirling numbers of the first kind

`math/vector-cycle-stirling-codes.elf` records each new label as either
a singleton or an insertion immediately after a predecessor among the
old labels. The checked recurrence is
`c(n+1,k+1) = c(n,k) + n c(n,k+1)`, with `c(0,0)=1` and zero
on the other size-zero and cycle-zero boundaries. It ranks and unranks
codes in those exact intervals and checks both uniqueness directions.

`math/vector-cycle-stirling-tables.elf` proves that a permutation
table on a distinct domain determines one insertion code and that
every such code realizes an exhaustive permutation table.
`math/vector-cycle-insertion-edges.elf` and
`math/vector-cycle-insertion-chains.elf` check that inserting a point
splits just the chosen predecessor's edge, preserving every other
edge. `math/vector-cycle-insertion-decompositions.elf` proves that the
insertion enlarges precisely the cycle containing that predecessor,
whereas a new singleton adds one component. The resulting decomposition
is realized as an ordinary checked vector cycle tally.

`math/vector-cycle-stirling-rank.elf` ranks and unranks actual
permutations with a prescribed ordinary cycle tally. Matching
decompositions of the same permutation shows that the cycle count is
independent of the supplied decomposition. Both uniqueness directions
of the vector ranks are checked. The examples cover the empty
permutation, the three permutations with two cycles on three labels,
and the eleven permutations with two cycles on four labels. The
three-label example reranks using an independently computed cycle
decomposition.

#### Cycle-count generating product

`math/vector-cycle-stirling-product.elf` constructs the dense natural
coefficients of `x(x+1)…(x+n−1)`, storing the constant term first.
It proves that the coefficient at every degree `k`, with zero beyond
the stored degree, is the checked unsigned Stirling count `c(n,k)`.

`math/vector-cycle-stirling-total.elf` certifies the entire coefficient
row and proves that summing it gives `n!`. The proof sums the
coefficients after each multiplication by `x+a`, which multiplies
the previous sum by `a+1`. Examples check the constant product
one and the row `[0, 2, 3, 1]` on three labels, summing to six.

#### Falling-factorial triangular rows

`math/stirling-falling-coefficients.elf` constructs the integer
coefficient row of the falling factorial `x(x−1)…(x−n+1)` and proves
that its degree-`k` coefficient is the unsigned first-kind count with
the sign `(−1)^(n−k)` for `k ≤ n`. It verifies each multiplication by
`x−a` using the integer arithmetic signature. The example checks
`[0, 2, −3, 1]` in ascending order on three labels.

`math/stirling-falling-basis.elf` computes the expansion rows for
powers of `x` under the falling-basis action
`x b_k = b_(k+1) + k b_k`. The coefficients are the checked second-kind
partition counts, using the last-element recurrence. Both arrays
have unit diagonal and rows whose degree is bounded by the row index.
The second-kind example checks the coefficient seven for four labels
and two blocks. These are triangular coefficient and recurrence
theorems.

`math/stirling-falling-action.elf` checks the basis action
`x b_a = b_(a+1) + a b_a` coefficient by coefficient in signed integer
arithmetic. `math/stirling-signed-composition.elf` distributes that
action through the signed dot products and proves the composition
`Σ_j S(n,j) s(j,k) = δ(n,k)`, using the second-kind array on the left
and the signed first-kind array on the right. The witnesses contain the
entire finite weighted sum. Examples check a diagonal one and an
off-diagonal zero.

`math/stirling-composition-coefficients.elf` connects the actual rows
in the dot product to the checked counts. Each signed polynomial in
the ladder is the falling factorial for its index, any two constructions
of that polynomial agree, and its coefficients use the verified signed
first-kind counts. Reads of the weight row recover the verified
second-kind partition counts.

`math/stirling-reverse-columns.elf` verifies the signed arithmetic
of the second-kind column recurrence. Using that recurrence,
`math/stirling-reverse-composition.elf` proves the opposite composition
`Σ_j s(n,j) S(j,k) = δ(n,k)`. Multiplication by the next falling
factor changes the current degree-`k` dot to the previous degree's
dot plus `(k−n)` times the current one. The correction vanishes on an
identity row. The theorem constructs the full signed dot-product
witness, and a separate read theorem links the second-kind columns to
the checked partition counts. Queries check a diagonal and an
off-diagonal entry.
