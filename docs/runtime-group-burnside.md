# The Frattini quotient and generation

In a finite runtime group of order (p^e), with (p) prime, every
commutator and every (p)-th power belongs to the Frattini subgroup.
The proof checks these two properties in each maximal proper subgroup.
The cyclic presentation of a maximal quotient lets the proof track
exact exponents of power translates. Products add exponents. The two
multiplication orders therefore have the same exponent, and their
commutator factor belongs to the maximal subgroup. Taking a (p)-th
power multiplies the exponent by (p), which makes the translate
belong to the maximal subgroup.

- [Exact exponent arithmetic for power translates](../math/runtime-group-cyclic-coset-arithmetic.elf)
- [Commutator and power membership](../math/runtime-group-burnside-kernel.elf)
- [Frattini coset equivalence and quotient laws](../math/runtime-group-frattini-quotient.elf)

The quotient is presented by ambient representatives and a checked
coset equivalence. Conjugation preserves the Frattini subgroup, and
multiplication and inversion respect coset equivalence. The theorem
`rbb-frattini-coset-commutes` proves commutativity in the quotient.
`rbb-frattini-coset-exponent` proves that raising any quotient element
to the (p)-th power gives the identity, so its exponent divides (p).

`rbb-frattini-generation-lifts` proves that a subgroup meeting every
Frattini coset contains the whole group. If the subgroup were proper,
a maximal proper overgroup would contain it and the Frattini subgroup,
contradicting the coset coverage. The converse coverage theorem is
`rbb-coset-cover-of-full`. These generation statements apply to any
finite runtime group. [Generation lifting](../math/runtime-group-frattini-lifting.elf)

## Canonical representatives

The quotient also has a finite canonical presentation. Coset equality
is decided by computing the unique left multiplier between the two
ambient elements and checking its subgroup membership. The complete
finite partition supplies one representative per coset. Projection
identifies exactly the equivalent ambient labels.

The canonical product multiplies ambient representatives and projects
the result. Its commutativity and the identity projection of all
ambient (p)-th powers are checked in
[runtime-group-frattini-representative-laws.elf](../math/runtime-group-frattini-representative-laws.elf).
The transversal and projection are in
[runtime-group-frattini-representatives.elf](../math/runtime-group-frattini-representatives.elf).

## A finite quotient basis

`rfb-frattini-basis` constructs an ordered list of quotient basis
generators. Starting at the Frattini subgroup, it repeatedly adjoins
an outside element. Each strict adjoining gives a subgroup of exactly
(p) times the previous order. The proof constructs all right
translates by the new generator's powers from (0) to (p-1) and
checks that their product labels are distinct and exhaust the enlarged
subgroup.

A flag of (r) such steps has exact index (p^r) over Frattini.
`rfb-eval-build` evaluates any word of (r) digits in
({0,ldots,p-1}) as a product of the chosen powers.
`rfb-coset-expand` constructs such a word for any quotient coset.
`rfb-coset-expand-unique` proves that two words evaluating to the same
coset agree at every digit. `rfb-eval-transport` also proves that the
evaluation respects the choice of base representative. These laws
give the basis in the elementary abelian quotient by explicit
existence and uniqueness of the bounded coefficient expansion.

- [Exact one-generator extension](../math/runtime-group-frattini-extension.elf)
- [Greedy flag and exact rank](../math/runtime-group-frattini-rank.elf)
- [Basis construction and unique coordinates](../math/runtime-group-frattini-coordinates.elf)

## Exact minimum number of generators

`rfm-burnside-generators` lifts the (r) chosen quotient basis
elements to a distinct generating list of the ambient group. Any
subgroup containing these lifts contains the value of every bounded
coefficient word and therefore meets every Frattini coset.

`rfm-burnside-lower-bound` proves that any generating list has
at least (r) entries. It scans the list starting at the Frattini
subgroup. Each retained generator multiplies the current subgroup
order by (p), and each skipped generator leaves it unchanged. If the
input list generates the group, the final subgroup is the whole group.
Cancellation in the exact order equation gives (p^k=p^r), and
injectivity of powers of one prime gives (k=r). Here (k) is the
number of retained generators, which is bounded by the original list
length.

`rfm-burnside-prune` returns an order-preserving generating
subsequence of exactly (r) entries from any generating list, even
one with repeated entries. In particular an inclusion-minimal
generating set has exactly the minimum cardinality. Generation
certificates consist of product expressions in the listed generators
and the identity.

- [Lifting the basis generators](../math/runtime-group-burnside-basis-lift.elf)
- [Checked greedy span](../math/runtime-group-burnside-span.elf)
- [Minimum cardinality](../math/runtime-group-burnside-minimal.elf)
- [Extracting a minimum generating subsequence](../math/runtime-group-burnside-prune.elf)

## Ordered generating tuples

`rbq-tuple-analyze` takes an ordered tuple of ambient labels, allowing
repeated entries. It constructs the matrix of bounded coefficient
rows in the Frattini quotient and checks each greedy row decision.
A discarded row represents an element already in the preceding
span. A retained row lies outside that span. The span itself is
the least subgroup containing the tuple and the Frattini subgroup,
and its quotient membership is invariant under the choice of
representatives.

The theorem returns the rank (q), the corank (d), and the exact
equation (q+d=r), where (r) is the Frattini rank. For full rank it
returns product expressions generating all ambient elements. For a
rank deficit it returns a proper subgroup containing the tuple and
an ambient element outside that subgroup. Thus the tuple generates
the group exactly when the associated quotient vectors have full
rank.

The one-entry step also has an exact finite count. If the current
span has order (p^q|Phi(G)|), that many ambient choices preserve
rank. The remaining (|G|-p^q|Phi(G)|) choices increase rank by one.
The checker constructs distinct lists for both branches and proves
the size equations. These are one-entry branching counts.

- [Full-rank generation and exact corank](../math/runtime-group-burnside-tuple-rank.elf)
- [Coordinate matrix and span semantics](../math/runtime-group-burnside-tuple-span.elf)
- [Ordered tuple decision](../math/runtime-group-burnside-tuple-decision.elf)
- [Exact branching counts](../math/runtime-group-burnside-tuple-choices.elf)

## Counting all ordered tuples

`rbz-p-group-census-build` computes a census from rank zero through
the Frattini rank (r), for any requested tuple length (s).
`rbz-census-counts` exposes the numeric list in descending rank
order. The entry for rank (r) is the exact number of generating
ordered tuples.

The numerical recurrence carries the current rank (q), current
span size (w), and number of positions left to fill. It multiplies
the continuation counts at ranks (q) and (q+1) by (w) and
(|G|-w), respectively, then adds the two counts. A finite choice
tree certifies the calculation. Each node partitions the ambient
labels into the two disjoint branches, and each branch contains a
continuation for every label in its list. A complete ordered tuple
walks through this tree to a leaf at its exact rank.
`rbz-generating-leaf` proves that the full-rank leaf contributes one
exactly when the tuple generates. The exhaustive tree is a
certificate of the recurrence.

For minimum-length tuples, where (s=r), `rbz-minimal-generating-product`
also verifies the product formula
[
prod_{i=0}^{r-1}igl(|G|-|Phi(G)|p^iigr).
]
Every position must increase rank in this case. The recurrence counts
arbitrary lengths.

- [Numerical recurrence](../math/runtime-group-burnside-census-count.elf)
- [Finite choice tree](../math/runtime-group-burnside-census-tree.elf)
- [Reading a tuple through its tree](../math/runtime-group-burnside-census-path.elf)
- [Complete census and exact generation count](../math/runtime-group-burnside-census.elf)
- [Minimum-length product formula](../math/runtime-group-burnside-census-product.elf)

## Closed count at arbitrary length

`rbx-p-group-generating-product` proves that the census counts
[
|Phi(G)|^sprod_{i=0}^{r-1}(p^s-p^i)
]
ordered generating tuples when (sge r), and zero when (s<r).
It proves the formula directly from the checked rank recurrence.
For a current span of size (w) and quotient corank (d), it factors
out (w^s) and reduces the recurrence to
[
F(px,d+1)=F(x,d+1)+(p^{d+1}-1)xF(x,d),
qquad
F(x,d)=prod_{i=0}^{d-1}(x-p^i).
]
The proof uses exact natural differences. At the first insufficient
length, the last difference is zero. At shorter lengths the
unreachable-rank theorem gives zero.

`rbx-product-evaluate` computes the count directly from
(p,|Phi(G)|,s,r). `rbx-generating-formula-unique` proves its result
equals the formula certified by the exhaustive census.

- [Factor shift and recurrence identity](../math/runtime-group-burnside-power-product.elf)
- [Normalization arithmetic](../math/runtime-group-burnside-product-arithmetic.elf)
- [Closed count and direct evaluator](../math/runtime-group-burnside-closed-count.elf)

## Generation probability

For a finite (p)-group, choose an ordered (s)-tuple uniformly from its
underlying group. The probability of generating the group is zero for (s<r),
where (r) is the Frattini rank. For (sge r) it is
[
  rac{prod_{0le i<r}(p^s-p^i)}{(p^r)^s}.
]
The empty product gives probability one in rank zero.

`rgp-census-probability` certifies equality with the exact census count
divided by (|G|^s) by cross multiplication. It also proves that both
denominators are positive. `rgp-ratio-build` evaluates the same integer pair
using only (p,r,s), and `rgp-independent-of-frattini` proves that two group
censuses with those parameters have the same probability even when their
group orders and Frattini orders differ. The returned numerator and
denominator use the displayed formula. See
[the generation probability proof](../math/runtime-group-generation-probability.elf).
