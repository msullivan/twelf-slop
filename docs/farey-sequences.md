# Finite Farey sequences

For each positive bound `B`, the Farey sequence contains exactly the
reduced fractions `n/d` with `0 <= n <= d` and `1 <= d <= B`, in
increasing order. The development constructs this sequence by finite
Stern–Brocot subdivision between `0/1` and `1/1`.

[math/stern-brocot.elf](../math/stern-brocot.elf) constructs the subdivision
tree. An interval with endpoints `u/v < p/q` and determinant
`p*v - u*q = 1` splits at `(u+p)/(v+q)` when `v+q <= B`.
`nat-sb-mediant-determinants` verifies the unit determinant for both
children. Otherwise the interval becomes a leaf and stores the strict
bound `B < v+q`. Child denominator sums increase by at least one.
`nat-sb-tree-fueled` uses this increase to decrease structural fuel,
and `nat-sb-tree-witness` constructs a finite tree for every bound
and every ascending unit-determinant interval with positive denominators.

[math/stern-brocot-frontier.elf](../math/stern-brocot-frontier.elf) flattens
the tree's leaves into an ordered chain of adjacent endpoints. The two
children share their parent's mediant, which appears at their join.
`nat-sb-frontier-increasing` certifies strict rational increase from
each starting vertex to every later vertex. Each edge has determinant
one, and `nat-sb-frontier-edge-empty` uses the Farey denominator bound
to rule out any fraction of denominator at most `B` between its endpoints.

[math/stern-brocot-coverage.elf](../math/stern-brocot-coverage.elf) searches
the tree by comparing exact cross products with each mediant.
`nat-sb-cover` proves that an admissible interior query appears as an
equivalent fraction. At a leaf, an interior query would have denominator
at least the sum of the endpoint denominators, contradicting the leaf's
cutoff. `nat-sb-frontier-cover` transports the found node to the chain.

[math/stern-brocot-farey.elf](../math/stern-brocot-farey.elf) adds the
unit-interval boundaries and proves the exact membership characterization.
`nat-sb-farey-cover` finds each admissible reduced numerator and
denominator as that exact pair, using Bézout to equate reduced pairs
with equal cross products. `nat-sb-farey-sound` certifies the unit
interval, denominator bound, and gcd-one property of every emitted pair.
`nat-sb-enumerate` returns the sequence as a list of natural-number
pairs. Its bound argument is the predecessor of the positive bound.

Queries check `F1 = [0/1, 1/1]` and
`F4 = [0/1, 1/4, 1/3, 1/2, 2/3, 3/4, 1/1]`. A search query
finds the exact pair for `3/4` in `F4`. Load the four modules in the
order linked above, after `continued-fraction-farey.elf`.

## Exact length

[math/farey-length-fibers.elf](../math/farey-length-fibers.elf) computes
`S = phi(1) + ... + phi(B)` from the existing totient certificates.
It partitions the finite ranks of size `S` into denominator blocks.
For a denominator `d > 1`, that block uses the existing bounded
coprime-residue ranks to represent the reduced numerators. At `d = 1`,
the sole residue is zero and its rank represents `1/1`. A separate rank
represents `0/1`. The rank conversions are total in both directions,
and each rank identifies one pair of coordinates. Each coordinate pair
has at most one rank.

[math/farey-length.elf](../math/farey-length.elf) ranks the vertices of
the ordered frontier by their positions. Strict increase proves that
two separate positions cannot represent the same pair. Farey soundness
and completeness then identify the frontier ranks with the denominator
ranks by exact numerator and denominator. Twelf checks the forward and
inverse rank constructions, as well as functionality and injectivity.
Tabulating the map supplies finite injection and surjection certificates,
so the two sizes are equal.

`nat-sb-farey-length` proves that the enumerated list has exactly
`1 + phi(1) + ... + phi(B)` entries for any positive `B`.
`nat-sb-enumerate-length` constructs the list, sum certificate, and
length witness together. The queries check lengths 2 and 7 at bounds
1 and 4. Load the two length modules in the order linked above, after
`totient-crt-cardinality.elf` and `stern-brocot-farey.elf`.

## Successor recurrence

[math/farey-successor.elf](../math/farey-successor.elf) verifies the
arithmetic successor formula. If `a/b`, `c/d`, and `e/f` are
consecutive at positive denominator bound `B`, then
`k = floor((B+b)/d)`, `a+e = k*c`, and `b+f = k*d`.
Adding the two determinant equations gives
`(a+e)*d = (b+f)*c`. Since `c/d` is reduced, Bézout implies
that `d` divides `b+f`. The right edge has `f <= B < d+f`,
so `B-f` is the division remainder of `B+b` modulo `d`.
The checked quotient and the two cancellation equations determine
the new pair uniquely.

`nat-sb-successor-compute` computes the pair directly from the
previous two fractions, their ascending unit determinant, and the
current positive denominator within the bound. It calls Euclidean
division and constructs both subtractions with addition witnesses.
`nat-sb-successor-compute-agrees` proves equality with the next
vertex when given its frontier edge certificate. If the current
fraction is below `1/1`, `nat-sb-successor-preserves` proves that the
step stays in the unit interval and preserves the positive denominator
bound and unit determinant. The denominator proof also recovers the
cutoff `B < d+f`.

[math/farey-successor-sequence.elf](../math/farey-successor-sequence.elf)
checks that the Farey frontier starts with `0/1` and `1/B`, follows
the successor rule for every subsequent vertex, and terminates at
`1/1`. The seed theorem obtains `1/B` from the first unit
determinant and its denominator cutoff. `nat-sb-recurrence-agrees`
proves exact list equality between any complete recurrence trace
and the Stern–Brocot enumeration. Queries check the direct step
from `0/1, 1/4` to `1/3` and complete recurrence traces at bounds
1 and 4. Load the two successor modules in the order linked above,
after `farey-length.elf`.

## Arithmetic execution and division count

[math/farey-execution.elf](../math/farey-execution.elf) runs the successor
recurrence directly. `nat-sb-execute` takes the predecessor of a
positive bound `B` and returns the sequence and the number of division
calls. It starts at `0/1, 1/B`, initializes a fuel budget of `B*B`,
and stops at `1/1`. Each advance uses one Euclidean division and the
arithmetic in the successor formula. The runtime query takes no
Stern–Brocot tree, totient count, or proof witness as an input.

[math/farey-execution-cost.elf](../math/farey-execution-cost.elf) proves
that the budget suffices and that every successful execution agrees
exactly with the certified Farey list. The proof transfers a certified
recurrence trace to the arithmetic loop and bounds the required fuel
using `phi(d) <= d <= B` for each denominator fiber. The proof uses
the totient sum to certify the arithmetic fuel budget.

`nat-sb-execute-division-log` extracts the Euclidean calls in order.
It reads one call from each advance and none from the terminal step.
If the list has `L` entries, `nat-sb-execute-length` and
`nat-sb-execute-correct` prove that the count is `L-2`, equivalently
`phi(1) + ... + phi(B) - 1`. The count measures invocations of the
division relation. Individual divisions and the remaining arithmetic
have their own Peano representation costs.

Direct queries check zero calls for `F1` and five calls for `F4`,
with both lists checked exactly. Load the two execution modules in
the order linked above, after `farey-successor-sequence.elf`.

## Reflection and the middle fraction

[math/farey-symmetry.elf](../math/farey-symmetry.elf) checks that the
complement of a reduced fraction `n/d` is the reduced fraction
`(d-n)/d`. The complement leaves the denominator unchanged.
Reflecting the endpoints of an edge and reversing their order
preserves determinant one and the denominator cutoff. Reflecting
all edges in reverse order therefore gives another certified frontier
from `0/1` to `1/1`.

[math/farey-symmetry-index.elf](../math/farey-symmetry-index.elf) verifies
that two certified frontiers have the same vertex at each ordinal.
Their next vertices must agree because a smaller next vertex would
be an admissible fraction inside the larger next edge, contradicting
its denominator cutoff. `nat-sb-sequence-reflect` proves that if
index `i` in a list of length `L` contains `n/d`, then index
`j = L-1-i` contains `(d-n)/d`. It returns addition witnesses
for `i+j = L-1` and `n+(d-n) = d`.

For every bound at least two, `nat-sb-farey-midpoint` identifies
`1/2` as the unique middle vertex. Reflection fixes its numerator
and denominator, so its index satisfies `i+i = L-1`. In particular,
the length is odd. Queries check that `1/4` and `3/4` occur at
indices 1 and 5 in `F4`, and that `1/2` has indices 1 and 3 in
`F2` and `F4`, respectively. Load the two symmetry modules in the
order linked above, after `farey-successor.elf` and `farey-length.elf`.

## Counting inside a Stern–Brocot interval

For an ascending pair `u/v < p/q` of determinant one, with both
denominators at most `B`, the number of reduced fractions strictly
inside the bounded interval is exactly the number of positive coprime
pairs `(a,b)` satisfying `a*q + b*v <= B`. The corresponding fraction
is `(a*p + b*u)/(a*q + b*v)`.

[math/farey-interval-ranks.elf](../math/farey-interval-ranks.elf) gives
finite ranks for just the interior vertices of a certified frontier.
It proves that the full frontier size is the interior count plus two.
[math/farey-interval-coefficients.elf](../math/farey-interval-coefficients.elf)
verifies that the two cross differences recover the coordinate pair,
and that coprimality of the coordinates is equivalent to coprimality
of the resulting numerator and denominator.

[math/farey-interval-count.elf](../math/farey-interval-count.elf) constructs
the bounded frontier and certifies its exact count.
`nat-sb-coefficient-decode` turns each interior rank into a weighted
coprime pair. `nat-sb-coefficient-encode` finds the exact rank of
each such pair, using the bounded Stern–Brocot search on the
corresponding fraction. The checked functionality and injectivity
lemmas make the correspondence a bijection.

At bound eight the interval `(1/3, 1/2)` has three interior terms.
The queries recover `(1,2)`, `(1,1)`, and `(2,1)` in frontier
order, corresponding to `3/8`, `2/5`, and `3/7`. At bound four the
same open interval is empty. Load the three interval modules in the
order linked above, after `farey-length-fibers.elf`, `farey-length.elf`,
and `farey-symmetry-index.elf`.

## Global cutoff rank

[math/farey-cutoff-search.elf](../math/farey-cutoff-search.elf) locates
a reduced cutoff in the Stern–Brocot subdivision. The cutoff may
have denominator greater than the Farey bound. An exact hit names
the matching vertex. A strict interior hit at a terminal edge
names its two neighboring vertices. A left turn retains the
current offset. A right turn adds the number of edges in the
left child. `nat-sb-flatten-span-open-size` identifies that
offset with one plus the number of interior vertices in the
isolated left interval, so it also equals one plus the count
of the weighted coprime pairs for that interval.

[math/farey-cutoff-order.elf](../math/farey-cutoff-order.elf) proves the
exact global count. `nat-sb-farey-cutoff-witness` computes a unique
rank `I` for any reduced cutoff in `[0,1]). A vertex is strictly
smaller than the cutoff exactly when its zero-based index `J`
satisfies `J < I`, and the prefix theorem constructs a vertex at
every such index in the emitted list. Thus `I` is the number
of strictly smaller terms. `nat-sb-farey-exact-rank` gives the
same index as the member's ordinal when its denominator is
within the bound.

In `F4`, the queries give ranks 0 for `0/1`, 1 for `1/5`,
4 for both `3/5` and `2/3`, and 6 for `1/1`. The fractions
`1/5` and `3/5` are absent from that sequence and receive
their insertion positions. Load the cutoff modules in the order
linked above, after `farey-interval-count.elf`.

## Raising the Farey bound by one

For each positive bound `B`, the refinement from `F_B` to
`F_(B+1)` preserves the old fractions in order. Between adjacent
old fractions `u/v` and `p/q`, it inserts their mediant
`(u+p)/(v+q)` exactly when `v+q=B+1`. Every reduced fraction in
`[0,1]` with denominator `B+1` occurs as such an insertion,
and no insertion was present at bound `B`.

- [math/farey-refine.elf](../math/farey-refine.elf) constructs the
  refinement of the Stern–Brocot subdivision and transfers it
  to its ordered frontier. Each new split produces two terminal
  edges at the raised bound.
- [math/farey-refine-members.elf](../math/farey-refine-members.elf)
  proves member preservation, classifies every member of the new
  frontier, and identifies the exact numerator and denominator
  of each insertion.
- [math/farey-refine-sequence.elf](../math/farey-refine-sequence.elf)
  lifts the classification to the certified Farey sequences.
  Its insertion trace relates the two emitted lists element by
  element. It proves that the number of insertions is
  `φ(B+1)` and that this equals the increase in sequence length.

Load these modules in order after `farey-length.elf`. The
enumeration queries check the insertion of `1/2` from `F1` to
`F2` and the four insertions from `F4` to `F5`.

## Counting arbitrary rational subintervals

[math/farey-rank-interval.elf](../math/farey-rank-interval.elf)
counts the terms between any two reduced rational cutoffs in
`[0,1]`. The denominator of a cutoff may exceed the Farey
bound. Each fence counts the terms strictly below its cutoff,
and an inclusive fence adds one exactly when the cutoff itself
belongs to the sequence.

For a closed lower endpoint use a strict fence, since the
terms counted by that fence are discarded. An open lower
endpoint uses an inclusive fence. At the upper end, use a
strict fence for an open endpoint and an inclusive fence for a
closed endpoint. With lower and upper fence ranks `L` and
`U`, the count is `max(0,U−L)`.

`nat-sb-farey-window-build` constructs the count certificate.
`nat-sb-farey-window-unrank` sends each local index `K` below
the count to the fraction at global index `L+K`.
`nat-sb-farey-window-rank` goes back by proving the unique
offset for each ordinal in the selected range. Both directions
also have counterparts for lookups in the emitted sequence.
The fence theorems show that the discarded prefix contains
exactly the terms below the lower cutoff, together with the
cutoff itself when the lower endpoint is open and the cutoff
belongs to the sequence.

The queries in `F4` count one fraction between `1/3` and
`2/3` with both ends open, three with both ends closed, and
two with either mixed convention. The equal-cutoff examples
check the empty open interval and the closed singleton.
Load this module after `farey-cutoff-order.elf`.

## An arithmetic sum over denominators

[math/farey-denominator-sum.elf](../math/farey-denominator-sum.elf)
constructs the finite sum over denominators `1 ≤ d ≤ B`. Each
summand counts integers `0 ≤ n ≤ d` such that `gcd(n,d) = 1`
and `n/d` meets both endpoint comparisons. Each comparison is
computed by cross multiplication. The endpoint flags in this
module describe membership directly, so `strict` means open
on either side. Equal reduced fractions are identified by their
numerators and denominators.

`nat-sb-den-reject-refutes` proves that a rejected pair violates
the acceptance predicate. `nat-sb-den-sum-rank` assigns a finite
index to any accepted pair within the bounds, and
`nat-sb-den-sum-unrank` and `nat-sb-den-sum-sound` recover an
accepted bounded pair at each index of the sum. The queries
independently compute the four counts for the interval between
`1/3` and `2/3` at bound 4. Load this module after
`farey-rank-interval.elf`.

[math/farey-denominator-bridge.elf](../math/farey-denominator-bridge.elf)
proves that the arithmetic sum equals the cutoff-rank count
for every positive bound and every pair of reduced cutoffs
in the unit interval. `nat-sb-farey-denominator-formula`
covers all four endpoint conventions. Its bijection preserves
each numerator and denominator pair while translating between
the interval index and the index in its denominator fiber.
Load the bridge after `farey-denominator-sum.elf`.

## Coprime ordered pairs in a square

[math/farey-coprime-square.elf](../math/farey-coprime-square.elf)
proves that the number of ordered pairs `(x,y)` with
`1 ≤ x,y ≤ B` and `gcd(x,y)=1` is `2|F_B|−3` for every
positive `B`. The square's rank set has one slot for
`(1,1)` and two copies of the denominator ranks with that
slot removed. The copies distinguish `x<y` and `y<x`.
The rank and unrank theorems prove that every slot names
one such pair and every such pair has a unique slot.

`nat-cs-farey-cardinality` relates the size of the square
rank set to the actual Farey sequence length. The queries
check counts of one and eleven at bounds one and four,
and exercise both orders of the pair with entries two and
three.

## Exact gcd fibers of a square

[math/coprime-square-gcd-scaling.elf](../math/coprime-square-gcd-scaling.elf)
proves that for a fixed positive gcd `g`, division by `g`
and scaling by `g` give inverse maps between the pairs
of gcd `g` in `[1,B]^2` and the coprime pairs in the square
of side `⌊B/g⌋`. The Euclidean remainder certifies the
quotient boundary in both directions.

[math/coprime-square-gcd-rank.elf](../math/coprime-square-gcd-rank.elf)
transfers the coprime-square ranking to each such fiber.
For `g ≤ B` the count is `2|F_⌊B/g⌋|−3`. A gcd
greater than `B` has an empty fiber. The examples
check the gcd-two and gcd-four counts at bound six
and rank and unrank the pair `(2,6)`.

[math/coprime-square-gcd-sum.elf](../math/coprime-square-gcd-sum.elf)
concatenates the gcd-fiber ranks and verifies a bijection
with the ordinary product rank of the full square. Thus
`Σ_{g=1}^B C(⌊B/g⌋) = B²`, where `C(k)` counts the coprime
ordered pairs of the positive square of side `k`.
The query checks that the three fibers at bound three
sum to nine.

## The Möbius floor sum for coprime pairs

[math/coprime-square-mobius-floor.elf](../math/coprime-square-mobius-floor.elf)
proves, for every positive bound `B`, that

```text
Σ_{d=1}^B μ(d) ⌊B/d⌋² = C(B) = 2|F_B| − 3.
```

The first equality has an arithmetic certificate that
records the quotient, its square, and its signed Möbius
weight at every positive divisor candidate through `B`.
Any two certificates for the same bound have the same
value.

[math/coprime-square-floor-reindex.elf](../math/coprime-square-floor-reindex.elf)
proves that the gcd bands whose gcd is a multiple of `d`
reindex to all the gcd bands of the square of side
`⌊B/d⌋`. The underlying quotient theorem verifies
`⌊⌊B/d⌋/h⌋ = ⌊B/(dh)⌋`.
[math/coprime-square-mobius-dispatch.elf](../math/coprime-square-mobius-dispatch.elf)
applies the Möbius divisor identity to the incidence rows,
so the weighted matrix calculation selects precisely the
gcd-one band. The queries verify sums of one, seven,
and eleven at bounds one, three, and four.

## Grouping the Möbius floor sum by quotient

[math/coprime-floor-blocks.elf](../math/coprime-floor-blocks.elf)
proves the exact lower boundary of each consecutive
quotient block. Starting from a right endpoint `r`, let
`q = ⌊B/r⌋`. Every divisor in
`⌊B/(q+1)⌋ < d ≤ r` has quotient `q`, and every
positive divisor at or below the lower boundary has a
strictly larger quotient.

[math/coprime-floor-group-eval.elf](../math/coprime-floor-group-eval.elf)
uses the blocks to evaluate the floor sum, consuming
the precomputed Möbius table from right to left. It
sums the Möbius values in each block and multiplies that
sum by the shared square `q²`.
[math/coprime-floor-group-correct.elf](../math/coprime-floor-group-correct.elf)
proves agreement with the term-by-term formula and the
coprime-square rank count.

[math/coprime-floor-group-cost.elf](../math/coprime-floor-group-cost.elf)
certifies that an evaluation with `K` blocks at bound
`B` visits exactly `B` Möbius values and uses exactly
`2K` floor divisions and `K` squares after table
construction. It constructs `⌊√B⌋` and proves
`K ≤ 2⌊√B⌋`. These are arithmetic operation counts.
The bound-six query checks four blocks, eight divisions,
and four squares. The bound-four query checks the result
of eleven coprime pairs.
