# Arithmetic

## Natural numbers

[math/nat.elf](../math/nat.elf) represents Peano naturals with zero
`nat/z` and successor `nat/s`. The three judgments `nat-eq`, `nat-le`,
and `nat-lt` express equality, weak order, and strict order.

`nat-add M N P` and `nat-mul M N P` witness the sum or product
respectively. Twelf checks that each pair of operands has a result and
that any two derivations for those operands have equal results.
`nat-add-right-zero`, `nat-add-right-succ`, `nat-add-comm`, and
`nat-add-assoc` verify the right identity, compatibility with successor
on the right, commutativity, and associativity of addition. All proofs use
empty worlds. In particular, their totality is over closed Peano numerals
and closed derivations.

## Integers and rationals

[math/int.elf](../math/int.elf) represents integers by a zero constructor
and signed nonzero magnitudes. The constructor argument is the predecessor
of the absolute value. Twelf checks totality of negation, addition, and
multiplication. It also checks that negation is involutive and that adding
an integer to its negation yields zero.

[math/rat.elf](../math/rat.elf) represents a rational by an integer numerator
and a strictly positive denominator, stored by predecessor. Equality
`rat-eq` compares cross products. Reflexivity is checked given a
multiplication derivation, which exists by totality of integer multiplication.
Symmetry is checked for every equality derivation. Addition, multiplication,
and negation on fractions are total. Reciprocal is defined for both nonzero
signs, and taking the reciprocal twice returns the original fraction.
Fractions are kept unreduced. The [rational field proofs](rational-laws.md)
show that cross-product equality is an equivalence relation and that
arithmetic on its equivalence classes satisfies the field laws.

## Division and primality

[math/prime.elf](../math/prime.elf) computes quotient and remainder by a
positive divisor. A countdown records how many successor steps remain
before the remainder reaches the divisor's predecessor. Twelf checks
totality and verifies two invariants of every division derivation.
`nat-divmod-range` proves that the remainder plus the countdown is the
divisor's predecessor. `nat-divmod-value` proves that the quotient times
the divisor plus the remainder is the dividend.

`nat-divides` and `nat-nondivides` use zero and positive remainder,
respectively. `nat-prime` checks that a candidate is at least two and
that division by each natural from two through its predecessor has
positive remainder. Queries check primality certificates for
2, 3, and 5.

## Infinitude of primes

[math/euclid.elf](../math/euclid.elf) proves Euclid's theorem with the
factorial construction. For every closed bound `B`, `nat-prime-above`
produces a closed `P`, a derivation of `nat-prime P`, and a derivation of
`nat-lt B P`. The file loads after `nat.elf` and `prime.elf`.

1. Division has unique quotient, remainder, and countdown. Exact division
   yields a multiplication derivation, and every multiplication by a positive
   divisor yields an exact division derivation.
2. Trial division through the predecessor of a number at least two yields
   either its primality certificate or a proper divisor of at least two.
   Induction builds a table of prime divisors for successively larger
   numbers. If trial division finds a proper divisor, the table supplies its
   prime divisor, which also divides the original number by multiplication
   composition.
3. For every bound `B`, `nat-factorial-witness` constructs a positive
   factorial. Every positive number up to `B` divides this factorial.
   Consequently a prime divisor of `B! + 1` must exceed `B`. A smaller
   divisor would divide both adjacent numbers, forcing the remainder of
   `B! + 1` to be both zero and one.

Examples find 2 above 0, 7 above 3, and 5 above 4. These queries exercise the
witness-producing proof. The universal statement is checked by Twelf's
coverage and termination analysis.

## The arithmetic Möbius function

[math/mobius.elf](../math/mobius.elf) defines the integer-valued
Möbius function by its divisor recurrence. The value at 1 is 1.
At a larger positive integer, the value is the negative of the
sum over its proper positive divisors. The prefix certificate
tests each candidate by Euclidean division. It includes a
divisibility proof at each retained candidate and a nonzero
remainder at each skipped candidate.

`nat-mobius-witness` constructs the value for every positive
integer, and `nat-mobius-unique` proves its uniqueness.
`nat-mobius-full-sum` constructs the full divisor sum with
value 1 at dividend 1 and 0 at every larger dividend.
`nat-mobius-full-sum-characterize` proves this identity for
any certified full sum. The queries check the values at 1, 2,
4, and 6 and the full sum at 6.

[math/divisor-enumeration.elf](../math/divisor-enumeration.elf)
constructs the descending list of positive divisors up to a
supplied bound. The soundness and completeness theorems
relate membership to divisibility, and every produced list
has distinct entries. For a positive dividend, using the
dividend as the bound enumerates every positive divisor.
`nat-divisors-mobius-identity` verifies the Möbius identity
as a sum over this independently constructed list. The
enumeration query checks that the divisors of 6 are
`[6, 3, 2, 1]`.

[math/mobius-prime-power.elf](../math/mobius-prime-power.elf)
proves the closed values at powers of any prime. The value
is 1 at exponent 0, −1 at exponent 1, and 0 at every larger
exponent. Every proper divisor of the next prime power
already divides the preceding power. The proof transfers
the proper-divisor sum to the preceding power, removes
unused candidates above it, and applies the full divisor
sum identity there. The queries verify all three cases
using the powers of two from 1 through 8.

[math/divisor-complement.elf](../math/divisor-complement.elf)
checks the quotient correspondence used to reindex a
divisor column. If `n = c·e`, rows `q` with `e | q | n`
correspond bijectively to positive divisors `r` of `c`
through `r·q = n`. The two constructors provide the
required multiplications and divisibility proofs.
The uniqueness lemmas certify both inverse directions.

[math/mobius-list-reindex.elf](../math/mobius-list-reindex.elf)
proves that two duplicate-free lists with the same entries
give equal Möbius sums. `nat-mobius-list-reindex` uses
membership certificates in both directions and deletes each
matched entry before recursing. The query checks the two
orders of the divisor list of 2.

[math/coprime-divisors.elf](../math/coprime-divisors.elf)
constructs the complete, duplicate-free divisor list of a
positive coprime product and records a factor pair at each
entry. In a product `a·b`, each divisor `d` has the form
`x·y` with `x | a` and `y | b`. The construction uses
`gcd(d,a)` for the left component and computes the right
component by exact division. The pair is unique when
`a` and `b` are coprime, and every pair of positive divisors
of the respective factors occurs. The query checks the list
for `2·3`.

[math/mobius-divisor-grid.elf](../math/mobius-divisor-grid.elf)
constructs the Cartesian list of products of the divisors of
two positive integers. When the integers are coprime, the list
has distinct entries and the same membership as the independently
enumerated list of divisors of their product.
`nat-mobius-grid-reindex` therefore identifies the Möbius
fold over this Cartesian list with the ordinary divisor sum.
The checked example builds `[6, 2, 3, 1]` in Cartesian order
and certifies its sum of zero.

[math/mobius-grid-fold.elf](../math/mobius-grid-fold.elf)
proves distributivity of a rectangular divisor sum whenever
each entry has the product of the two corresponding Möbius
weights. It also proves the cancellation step for a rectangle
with all but the largest entry supplied.

[math/mobius-multiplicative.elf](../math/mobius-multiplicative.elf)
uses that step to prove `μ(a·b) = μ(a)μ(b)` for every coprime
pair of positive integers. The proof inducts on `a·b`. Every
grid entry except the pair `(a,b)` has a strictly smaller
product and remains a coprime pair. The full divisor-sum
identity then determines the remaining entry. The checked
queries cover `1·2`, `2·3`, and `4·3`.

[math/mobius-factorization.elf](../math/mobius-factorization.elf)
groups any certified prime factorization into coprime prime
powers and evaluates the Möbius function by multiplying their
closed values. The fold agrees with the divisor recurrence,
so its value is independent of the input factorization and
grouping. For squarefree integers the prime count is also
independent of the transcript, by uniqueness of prime
factorization up to permutation.

The classification returns either a prime-square divisor
and value zero, or groups of exponent one and the sign
`(−1)^k` for their count `k`. The squarefree certificate
refutes any proposed prime-square divisor. Conversely, the
zero-to-square theorem constructs an actual prime-square
divisor from a certified zero value. The queries check
`1`, `3`, `6`, and `12`.

## The Euler totient divisor sum

[math/totient-divisor-scaling.elf](../math/totient-divisor-scaling.elf)
reduces each residue `0 ≤ x < n` by its gcd with the positive
modulus `n`. The denominator `d = n/gcd(x,n)` divides `n`,
and the resulting numerator lies in `[0,d)` and is coprime to
`d`. Scaling by `n/d` recovers the original residue. Both
directions are unique, including the residue-zero fiber at
`d = 1`.

[math/totient-divisor-identity.elf](../math/totient-divisor-identity.elf)
uses that bijection to prove `Σ_{d|n} φ(d) = n`. It ranks the
coprime numerators inside each denominator fiber and joins
the finite ranks over the independently enumerated positive
divisors. `nat-euler-totient-divisor-sum` constructs the
exact sum for every positive `n`, and the exactness theorem
covers any certified full divisor sum. The queries verify the
lists and sum values at `n = 1` and `n = 6`.

## The Euler totient Möbius formula

[math/totient-mobius-census.elf](../math/totient-mobius-census.elf)
uses the totient divisor identity to verify that the divisor
incidence matrix sends the vector of totients to the vector
of positive integers through the supplied bound.

[math/totient-mobius-formula.elf](../math/totient-mobius-formula.elf)
applies the checked weighted cancellation to prove
`φ(n) = Σ_{d|n} μ(d)(n/d)` for every positive `n`. The
arithmetic certificate records each divisor, its exact
complementary quotient, its signed Möbius weight, and the sum.
The terms form a duplicate-free enumeration of all positive
divisors, independently of the matrix calculation. The queries
check the formula at `1`, `6`, and `12`.

[math/totient-mobius-formula-unique.elf](../math/totient-mobius-formula-unique.elf)
proves that the signed sum is independent of the divisor
enumeration. The complementary quotient and Möbius weight of
each divisor are unique. The proof matches those terms across
any two complete, duplicate-free lists.
`nat-euler-totient-mobius-formula-exact` identifies every
certified arithmetic sum with the totient.

## Evaluating the totient from a prime factorization

[math/totient-factor-eval.elf](../math/totient-factor-eval.elf)
evaluates the totient from grouped prime powers. For each
block `p^(e+1)`, it reads `p^e` from the power certificate
and multiplies by `p−1`. It multiplies the block values,
starting at one. The arithmetic fold visits each supplied
block once and makes two calls to natural-number
multiplication per block. The entry points accept grouped
powers, a prime-factor transcript, or a positive integer
whose transcript is computed first. None of these evaluator
clauses enumerate residues or units. The multiplication
count describes the fold after grouping.

[math/totient-factor-correct.elf](../math/totient-factor-correct.elf)
verifies agreement with the coprime-residue definition using
the prime-power formula and totient multiplicativity.
It proves that changing the transcript or grouping gives
the same value. The arithmetic queries cover `1` and `6`,
and the agreement query checks `φ(12)=4` with two
prime-power blocks.

## Building a Möbius table from factor transcripts

[math/mobius-factor-table-eval.elf](../math/mobius-factor-table-eval.elf)
evaluates the positive inputs through a bound from one
prime-factorization table. An entry groups the first prime
and its occurrences. A singleton block flips the sign of
the recursively evaluated cofactor. A repeated block
returns zero immediately. The evaluator uses neither
proper-divisor sums nor signed multiplication.

[math/mobius-factor-table-correct.elf](../math/mobius-factor-table-correct.elf)
proves pointwise agreement with the divisor recurrence.
Its separate certification function converts the table
to the recurrence certificates used by other developments.

[math/mobius-factor-table-cost.elf](../math/mobius-factor-table-cost.elf)
certifies one table entry per positive input and exact
counts of grouping calls, sign flips, early stops and
prime comparisons. Each grouping call compares the head
prime once with each remaining entry of its flat factor
transcript. If an entry at `n` examines `k` blocks,
the proof gives `2^k ≤ n`. These counts concern the
evaluation after the prime-factorization table is
available. Through six, the example verifies six
grouping calls and two prime comparisons. At twelve,
the first block repeats and terminates the evaluation.

### Least-prime recurrence for Möbius tables

[math/least-prime-factor.elf](../math/least-prime-factor.elf)
constructs a table of least prime factors and their quotients for every
input from two through the bound. The trial scan retains evidence that all
candidates below the first successful divisor fail and records its exact
number of division calls. The least factor and its quotient are unique.

[math/mobius-least-prime-eval.elf](../math/mobius-least-prime-eval.elf)
evaluates the Möbius table in increasing order from the least-prime table.
The entry at one is one. For an entry with least factor `p` and quotient
`q`, a unit quotient gives minus one. Otherwise the least factor of
`q` is at least `p`. Equality gives zero and strict inequality gives the
negative of the earlier entry at `q`.
[math/mobius-least-prime-correct.elf](../math/mobius-least-prime-correct.elf)
proves pointwise agreement with the divisor-sum recurrence and constructs
its certificates from the evaluated table.

[math/least-prime-sieve-events.elf](../math/least-prime-sieve-events.elf)
proves that every composite has a unique representation `q*p` with
prime `p` at most the least prime factor of `q` and `q ≥ 2`.
This is the generation rule for a linear sieve. The theorem checks the
event representation, while the implemented metadata constructor uses trial
division.

[math/mobius-least-prime-cost.elf](../math/mobius-least-prime-cost.elf)
counts one entry for each positive input through the bound and one
recurrence update for each input starting at two. There is at most one
least-factor comparison and one prior Möbius entry read per update.
The counts cover recurrence-level operations with metadata supplied.
Trial-search preparation and the costs of unary comparisons and linked-table
lookups are outside this measure. Through twelve, the example checks eleven
updates, six least-factor comparisons, and two prior Möbius reads, with
values one at six and zero at twelve.

[math/least-prime-sieve-emission.elf](../math/least-prime-sieve-emission.elf)
constructs bounded sieve rows from a supplied least-factor table.
For each generator it tries the primes in that generator's prefix.
The candidate test compares the prime with the generator's least factor
and computes a product only when the prime passes that comparison.
An in-range product produces a write certificate whose factor and quotient
agree with the existing least-factor table. The row and sweep traces
carry exact comparison, multiplication, and write counts.
Through six, the example checks eleven comparisons, eight multiplications,
and two writes. The current sweep uses supplied metadata and scans the whole
prime prefix, so the counts describe this implementation. Using the emitted
writes to populate the metadata and stopping at the first failed comparison
remain separate steps toward a forward linear sieve.

[math/least-prime-sieve-causality.elf](../math/least-prime-sieve-causality.elf)
proves that a sieve event writes a cell strictly after its generator and
uses a prime at most that generator. Given the independent least-factor
certificate for a cell and a proof that no earlier generator can mark it,
the empty-cell theorem certifies that the cell index is prime.

[math/least-prime-sieve-pending.elf](../math/least-prime-sieve-pending.elf)
proves that two normalized events for the same target agree on their prime
and generator using only the two events. Its cursor store retains each
first write, counts replays as zero fresh writes, and certifies the cell
before and after an update. Advancing the cursor consumes its current cell.

[math/least-prime-sieve-pending-rows.elf](../math/least-prime-sieve-pending-rows.elf)
applies a generated row to the pending cursor in prime order. Event
causality ensures that the row can run after consuming the generator's
own cell. The example writes four from generator two, reads an empty
cell at three and the event at four, and checks that replay adds zero
fresh writes. The pending operations use no least-factor certificate
for their target cells. Completing the forward sieve requires the
invariant that every eligible earlier event is present at the cursor.

[math/least-prime-sieve-pending-frame.elf](../math/least-prime-sieve-pending-frame.elf)
proves that a write preserves reads at every distinct cursor path.
Advancing the cursor returns its old head and preserves all later reads.

[math/least-prime-sieve-pending-provenance.elf](../math/least-prime-sieve-pending-provenance.elf)
checks the invariant that every pending event originates in an already
processed row. If the cursor is at `k+1` and its pending events originate
through `k`, the consumed cell has that same bound. After applying row
`k+1`, the remaining cursor's events originate through `k+1`.
This preservation theorem concerns stored events. Using an empty cell to
certify primality still requires proving that all eligible earlier events
have been written.

[math/least-prime-sieve-row-coverage.elf](../math/least-prime-sieve-row-coverage.elf)
proves each normalized in-range event appears in its generator's row
when that row uses the generator's entire prime prefix. It locates the
event's prime in the prefix and rules out both candidate rejection cases.

[math/least-prime-sieve-pending-completeness.elf](../math/least-prime-sieve-pending-completeness.elf)
proves that applying a row marks every target covered by its emission trace.
A later candidate preserves all previously marked cells, including on a
replay at an already occupied target.

[math/least-prime-sieve-history.elf](../math/least-prime-sieve-history.elf)
proves completeness across a forward history of rows starting at two.
Every in-range normalized event from a processed generator has a marked
target if that target is still at or after the cursor. In particular, an
empty current cell within the sieve bound excludes every normalized event
for it. Histories contain rows constructed from their generator prefixes.

[math/least-prime-sieve-selection.elf](../math/least-prime-sieve-selection.elf)
extracts the prime and quotient directly from the pending cursor. It
returns the current index and one for an empty cell, or the prime and
generator of a stored event. The checked correctness theorem compares
this result with any independently certified least factorization of the
cursor index. The initial example selects two and one from the empty
cursor. Constructing the proof-bearing catalog prefix from these selections
remains separate from this extraction and its correctness theorem.

[math/least-prime-sieve-normalization.elf](../math/least-prime-sieve-normalization.elf)
normalizes a proper prime divisor of the current index using the catalog
through the preceding index. If the prime exceeds its quotient's least
factor, that factor is a strictly smaller prime divisor of the same index.
The checked descent yields a normalized event with prime at most the
starting divisor.

[math/least-prime-sieve-certificate.elf](../math/least-prime-sieve-certificate.elf)
constructs the current cell's existing least-factor certificate type from
its pending selection, history, and preceding catalog. A hypothetical
smaller divisor produces a normalized event, contradicting the empty-cell
theorem or agreement of two events. The selected factor and quotient come
from the cursor. The certificate builder still computes nonzero remainders
for smaller candidates because the existing `nat-trial` type stores those
remainder witnesses. The resulting certificate can be appended to the
catalog used to build subsequent rows.

The checked next-entry relation returns both the newly certified catalog
entry and its row. It takes the currently reachable pending state and the
preceding prefix. The examples generate the rows at two and three from the
empty initial cursor and an extended prefix, including the remainder
certificate for excluding divisor two at three.

### Complete forward least-prime sieve

[math/least-prime-sieve-driver.elf](../math/least-prime-sieve-driver.elf)
constructs the full least-factor catalog through any natural bound.
It starts with an empty pending cursor and the catalog through one.
Each step consumes one cell, certifies its selected factor and quotient,
extends the catalog, generates the bounded row, and applies it to the
remaining cursor. The input is the bound alone.

[math/least-prime-sieve-apply.elf](../math/least-prime-sieve-apply.elf)
returns row application traces as data for the next history.
[math/least-prime-sieve-apply-correct.elf](../math/least-prime-sieve-apply-correct.elf)
proves that these traces preserve every previous mark and mark every
eligible target. The history completeness theorem covers the new traces.

The driver accumulates exact counts of prime comparisons, product
computations, in-range hits, and fresh writes. Through six it checks
eleven comparisons, eight products, two hits, and two fresh writes.
The example also checks least factor two with quotient three at six
and least factor five with quotient one at five. These are counts for
the implemented full-prefix scans. Remainder witnesses used to build
the existing certificate type are produced separately and are outside
the row-level counters.

[math/least-prime-sieve-write-balance.elf](../math/least-prime-sieve-write-balance.elf)
proves that applying a row increases the number of occupied pending cells
by exactly the number of fresh writes. Every occupied index is at most the
sieve bound, so the pending count is zero at the final cursor.

[math/least-prime-sieve-composite-count.elf](../math/least-prime-sieve-composite-count.elf)
counts catalog entries whose least-prime quotient is at least two.
Consuming a cell conserves the sum of pending occupancy and this catalog
count. The proof transfers one unit from the pending count to the
catalog count when the consumed cell holds an event.

[math/least-prime-sieve-global-count.elf](../math/least-prime-sieve-global-count.elf)
proves that the complete driver's fresh-write counter equals the
number of composite entries through its inclusive bound. The proof
combines the row balance, conservation on consumption, and zero
pending occupancy at termination.

[math/least-prime-sieve-fresh-key.elf](../math/least-prime-sieve-fresh-key.elf)
proves that two fresh-write witnesses for the same key in one row name
the same position. [math/least-prime-sieve-fresh-history.elf](../math/least-prime-sieve-fresh-history.elf)
extracts the executed sweep trace and proves that a fresh write to a key
rules out another fresh write to that key in any later row. A later
occurrence would either target a cell the cursor has already passed or
find the first write's mark still present.

[math/least-prime-sieve-mark-origin.elf](../math/least-prime-sieve-mark-origin.elf)
traces a consumed mark back to its first write or to an occupied input
cell. With an empty initial cursor only the fresh-write case is possible.
[math/least-prime-sieve-composite-origin.elf](../math/least-prime-sieve-composite-origin.elf)
connects every composite member of the complete driver's output catalog
to a marked consumption and returns its fresh-write witness in the
extracted sweep. The sweep uniqueness theorem identifies any two such
witnesses for the same key.

### Coprime-square evaluation from the sieve

[math/mobius-sieve-table.elf](../math/mobius-sieve-table.elf) runs the
complete least-prime sieve, evaluates the ascending Möbius recurrence
using that catalog, and projects the resulting integers in descending
divisor order. The projection carries a witness identifying each value
with its recurrence entry.

[math/coprime-floor-sieve-eval.elf](../math/coprime-floor-sieve-eval.elf)
consumes those integers by the existing quotient-block rule. The
calculation needs the values themselves. Its independent correctness
proof lifts the same window, quotient, square, and summation witnesses
to the certified Möbius relation, then uses the coprime-square theorem.
[math/coprime-floor-sieve-correct.elf](../math/coprime-floor-sieve-correct.elf)

[math/coprime-floor-sieve-compose.elf](../math/coprime-floor-sieve-compose.elf)
exposes the complete numeric pipeline from a bound. It records the sieve
and recurrence counts separately, two floor divisions and one square
per quotient block, and one visit per bound entry for each of the
projection and grouped scans. It sums sieve and recurrence comparisons
and sums recurrence value reads with both complete value scans.
These counters describe the named operations. They exclude certificate
remainder work and the cost of traversing linked indices.

The example at six computes 23 coprime pairs with eleven sieve comparisons,
eight sieve products, two hits and fresh writes, five recurrence updates,
two recurrence comparisons, one recurrence value read, four quotient
blocks, eight floor divisions, and thirteen projected or read values
across the three value-reading stages. The example at four also checks
the coprime-square certificate for eleven pairs.

### Cached Möbius prefix differences

[math/coprime-floor-prefix-cache.elf](../math/coprime-floor-prefix-cache.elf)
constructs the Möbius prefix sums by one ascending accumulation through
the sieve-derived values. Its work theorem counts one signed addition
per stored prefix. A smaller bound can reuse the suffix of the
descending cache by following links without recomputing sums.

[math/coprime-floor-prefix-eval.elf](../math/coprime-floor-prefix-eval.elf)
uses the difference of two prefix endpoints as each quotient block's
weight. It retains the low endpoint for the next block. The trace
counts one endpoint request, one negation, one addition for the
difference, one square, and two floor divisions per block. Traversal
of the linked prefixes still follows one link per divisor covered.

[math/coprime-floor-prefix-correct.elf](../math/coprime-floor-prefix-correct.elf)
proves that each difference equals the sum over the corresponding
Möbius window. It lifts the cached evaluation to the earlier grouped
calculation using the same quotient, weighting, and accumulation
witnesses.

[math/coprime-floor-prefix-compose.elf](../math/coprime-floor-prefix-compose.elf)
runs the complete pipeline or queries an existing cache, including at
a smaller bound. For bound B and K quotient blocks, a warm query saves
exactly B − K additions for block weights and performs K endpoint
negations. A cold calculation uses B + K additions to build the cache
and form those weights. Multiplication and final block accumulation
retain their previous costs. Linked endpoint traversal is counted
separately from arithmetic.

Through six, the example checks every cached prefix and obtains 23 pairs
in four blocks. It saves two online weight additions, and the cold cache
and weights use ten additions. Reusing that cache through four gives
eleven pairs in three blocks. The direct example through four also
checks the coprime-square certificate.

### Coprime rectangles and their gcd fibers

[math/coprime-rectangle-count.elf](../math/coprime-rectangle-count.elf)
computes the number of coprime ordered pairs in a positive rectangle.
It takes the square whose side is the larger rectangle bound and
filters its existing coprime ranks by the two coordinate bounds.
[math/coprime-rectangle-rank.elf](../math/coprime-rectangle-rank.elf)
proves that the retained indices and the rectangle's coprime pairs
are in bijection. Ranking covers every pair, unranking is sound, and
both the pair at an index and the index of a pair are unique.

[math/coprime-rectangle-scaling.elf](../math/coprime-rectangle-scaling.elf)
proves that division by a positive common gcd g and scaling by g
give inverse correspondences between the exact gcd-g fiber of the
rectangle with sides A and B and the coprime pairs with sides
floor(A/g) and floor(B/g). The two bounds are certified independently.
[math/coprime-rectangle-fibers.elf](../math/coprime-rectangle-fibers.elf)
uses that correspondence to count and rank each admissible fiber.
The example checks five coprime pairs in the 2 by 3 rectangle and
one pair in its gcd-two fiber, namely (2,2). The count implementation
enumerates filtered square ranks.

[math/coprime-rectangle-cutoff.elf](../math/coprime-rectangle-cutoff.elf)
selects the smaller side as the exact gcd cutoff.
[math/coprime-rectangle-fiber-sum.elf](../math/coprime-rectangle-fiber-sum.elf)
ranks and unranks the disjoint sum of the gcd fibers through that
cutoff. [math/coprime-rectangle-product-rank.elf](../math/coprime-rectangle-product-rank.elf)
provides ordinary rectangular product ranks.
[math/coprime-rectangle-partition.elf](../math/coprime-rectangle-partition.elf)
tabulates the bijection between those ranks and the disjoint sum.
It proves that the gcd fiber counts sum to A × B, with a checked
2 by 3 example.

[math/coprime-rectangle-floor-reindex.elf](../math/coprime-rectangle-floor-reindex.elf)
reindexes each divisibility column by dividing both sides by the
column's positive divisor. Floor division preserves the order of the
sides, so the reduced gcd cutoff is the floor of the original cutoff.
The rectangular partition theorem then identifies the column count
with the product of the two floor quotients.

[math/coprime-rectangle-mobius-dispatch.elf](../math/coprime-rectangle-mobius-dispatch.elf)
uses the existing Möbius divisor-sum identity to select the gcd-one
fiber. [math/coprime-rectangle-mobius-floor.elf](../math/coprime-rectangle-mobius-floor.elf)
proves that the sum of μ(d) floor(A/d) floor(B/d) through the smaller
side equals the exact number of coprime ordered pairs. The integer
value of the weighted sum is unique. Both orientations of the 2 by 3
rectangle give five.

### Grouped mixed quotient calculation

[math/coprime-rectangle-quotient-blocks.elf](../math/coprime-rectangle-quotient-blocks.elf)
combines the two per-side quotient runs. The exact mixed interval has
an excluded lower endpoint given by the larger lower cut and an
inclusive upper endpoint given by the smaller upper endpoint. The
checker verifies both directions of the interval characterization.
At cursor five in a 6 by 8 rectangle, the quotient pair (1,1) has
interval (4,6].

[math/coprime-rectangle-quotient-eval.elf](../math/coprime-rectangle-quotient-eval.elf)
uses cached Möbius prefix differences across the joint intervals.
It counts four floor divisions and one mixed quotient product per
block. The block count is at most the smaller side. Upper endpoints
are available from a separate proof so the descending evaluator can
advance using just the lower cuts.
[math/coprime-rectangle-quotient-correct.elf](../math/coprime-rectangle-quotient-correct.elf)
proves agreement with the mixed weighted-floor formula.
[math/coprime-rectangle-quotient-compose.elf](../math/coprime-rectangle-quotient-compose.elf)
runs the sieve, prefix accumulation, and grouped rectangle evaluation.
The checked 2 by 3 example gives five pairs in two blocks and eight
floor divisions.

[math/coprime-rectangle-quotient-budget.elf](../math/coprime-rectangle-quotient-budget.elf)
bounds the number of joint blocks using any pivot T. At or below T,
each block uses at least one of the T available divisor indices.
Above T, the pair's quotient sum increases strictly at each joint
cut. Its ceiling is floor(A/(T+1)) + floor(B/(T+1)). This gives a
total block bound of T plus that ceiling. Choosing T as floor(sqrt(A+B))
gives at most 2T blocks and 8T floor divisions in the main grouped
calculation. These arithmetic bounds concern the quotient-block stage.
The 6 by 8 example verifies 32 pairs in five blocks and twenty floor
divisions, below the square-root budgets of six and twenty-four.
