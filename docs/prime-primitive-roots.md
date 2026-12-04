# Primitive roots at a runtime prime modulus

The prime-residue development uses natural representatives and
modulus-indexed congruence. It reuses the cyclicity argument through
runtime order certificates and the existing runtime polynomial root bound.

[Canonical enumeration](../math/prime-primitive-enumeration.elf) constructs
the distinct list of the `p − 1` nonzero residues, with both membership
directions. Fermat supplies `p − 1` as a common exponent. Conversely, the
root bound for `x^e − 1` shows that any positive common exponent `e` is
at least the length of the enumeration.

[Exact orders](../math/prime-primitive-orders.elf) computes the first
positive unit power from a given killing exponent and retains nonunit
certificates for all smaller positive exponents. Exact order divides
every killing exponent and is preserved by congruence of natural
representatives.

[Combining orders](../math/prime-primitive-order-combine.elf) realizes
the least common multiple of two orders by a canonical residue.
It extracts two coprime divisor orders, multiplies the corresponding
powers, and reduces the result modulo the original prime.

[Primitive root construction](../math/prime-primitive-root.elf) folds the
order-LCM construction over the full nonzero enumeration. The realized
common exponent divides `p − 1` because the enumeration has Fermat
exponent `p − 1`. The root bound gives the reverse inequality. The
theorem `fp-primitive-root-build` returns a positive canonical residue
whose exact order is `p − 1`.

[The power permutation](../math/prime-primitive-powers.elf) constructs the
canonical powers with exponents from `0` through `p − 2`. Every power is
nonzero because a complementary power multiplies it to one. A collision
at two different bounded exponents would yield a smaller positive unit
power, so the finite map is injective. The checked square-map theorem
then gives a preimage for every nonzero residue. The main constructor is
`fp-primitive-root-complete`, with
`fp-primitive-power-find` for exponent lookup and
`fp-primitive-exponent-unique` for uniqueness.

Executable examples cover the full construction modulo two and the
power permutation of the certified order-two residue modulo three.

[Orders of powers](../math/prime-primitive-totient.elf) proves that the
`k`-th power of an element of order `N` has order `N / gcd(k,N)`.
In particular, the `k`-th power of a primitive root is itself primitive
exactly when `k` is coprime to `p − 1`. The statement includes exponent
zero, which accounts for the one-element multiplicative group modulo two.

[Counting primitive roots](../math/prime-primitive-count.elf) filters
the primitive power permutation at the coprime exponent positions.
`fp-primitive-count-build` constructs a duplicate-free list of length
`φ(p − 1)`. The soundness and completeness theorems give the two
membership directions for positive canonical residues of exact order
`p − 1`. The natural-number totient independently counts the exponents
in `[0,N)` whose gcd with `N` is one, and its count is unique. Queries
check `φ(1) = 1`, `φ(4) = 2`, and the full enumeration modulo two.

[Totient of prime powers](../math/totient-prime-power.elf) gives the exact
formula `φ(p^(e+1)) = (p−1)p^e` for a runtime prime. A positive prime-power
modulus has the same coprime positions as its base prime. The proof
counts those positions using the division countdown, which records one
excluded multiple per complete block of `p` residues. A query checks
`φ(8) = 4`.

## Chinese remainder bijection on units

`math/totient-crt-units.elf` formalizes the restriction of Chinese
remaindering to coprime residues. Given positive coprime moduli,
`nat-tc-unit-project` takes a bounded unit of their product to its two
canonical factor residues, and `nat-tc-unit-lift` constructs a bounded
product unit from any pair of bounded factor units. The two uniqueness
theorems make the shared `nat-tc-unit-triple` relation bijective on
these bounded residues. Modulus one is included, with zero as its only
canonical representative.

`math/totient-crt-rank.elf` puts the units of every counted prefix in
bijection with finite ordinals of the size recorded by the totient
judgment. Its ranks enumerate the retained representatives in descending
order. The checked ranking and unranking judgments are total and unique
on their respective domains.

`math/totient-crt-product.elf` identifies a pair of factor ordinals
with one ordinal of their product size. This independent construction
splits the product ordinal into equal-size blocks with the right
component varying inside each block.

`math/totient-crt-cardinality.elf` composes the residue ranks, CRT,
and the product ordinals into a bijection. It tabulates the forward
map and checks injectivity and surjectivity using the pointwise
inverse. `nat-euler-totient-multiplicative` proves
`φ(ab) = φ(a)φ(b)` for any positive coprime `a` and `b`. Its
`-build` variant computes the product and all three totients from
the factors and coprimality evidence. Checked examples cover
`φ(12) = φ(3)φ(4) = 4` and the factor one.

## Multiplication on residue units

`math/euler-units.elf` materializes the bounded residue units of any
positive modulus from its totient certificate. The list contains each
unit exactly once. Multiplication by a unit, followed by canonical
reduction, again gives a bounded unit and is injective by modular
cancellation.

`math/euler-unit-permutation.elf` lifts this pointwise construction
to a permutation of the full unit list. The certificate records a
deletion for each image, so it verifies every unit is used exactly once.

`math/euler-theorem.elf` proves that this permutation preserves the
natural product of the unit list. The product of the images is also
congruent to the original product scaled by `a^φ(m)`. The original
product is itself a unit, so cancelling it proves Euler's theorem for
every positive modulus `m` and every natural `a` coprime to `m`.
`nat-euler-theorem-powmod` gives the corresponding canonical modular
power result. Checked examples use the composite modulus four and the
modulus-one case, where the canonical residue of one is zero.

## Multiplicative orders for all positive moduli

`math/modular-order.elf` gives every coprime base a unique least
positive exponent whose power is congruent to one. The unit-power
exponents are exactly the multiples of this order, including exponent
zero. At modulus one the order is one for every base. For moduli
greater than one, the search and division proofs reuse the existing
order certificates. The arithmetic argument uses the fact that one
is in range as a canonical residue.

`nat-modular-order-totient` computes an exact order from a totient
certificate and gives a divisibility witness, while
`nat-modular-order-totient-factor` proves divisibility for a supplied
order. `nat-modular-order-totient-build` also computes the totient
certificate. Checked examples show order two for three modulo four
and order one for zero modulo one.

`math/modular-order-crt.elf` proves that the order modulo a product
of positive coprime factors is the least common multiple of the two
factor orders for the same base. The builder constructs the product
order using only the factor orders and the modulus product. It uses
the LCM as a bound for exact order search. The checked example obtains
the order of five modulo six from its orders modulo two and three.

## The Carmichael exponent

`math/carmichael-fold.elf` folds the least common multiple of the
individual exact orders. It proves that the common unit exponents
are exactly the multiples of the folded value.

`math/carmichael-exponent.elf` applies the fold to the complete
bounded unit list of any positive modulus. The resulting Carmichael
exponent is positive and unique, divides the totient, and works for
every coprime natural base via canonical reduction. The builder can
use Euler's theorem as a bound for finding the individual orders or
take a supplied positive common exponent. Checked examples include
the modulus-one convention, modulus four, and the strict inequality
between the Carmichael exponent two and the totient four at modulus
eight.

`math/carmichael-crt.elf` proves that the Carmichael exponent of a
product of positive coprime factors is the LCM of their Carmichael
exponents. A common exponent descends to each factor by lifting its
units through CRT with residue one at the other factor. Conversely,
an exponent common to both factors acts as one on each product unit
by combining its two congruences. The builder uses the LCM as the
order-search bound for the product, and the checked example computes
the exponent of six from those of two and three.

`math/carmichael-prime-power.elf` proves the prime formula
`λ(p)=p−1` and shows that `p−1` always divides `λ(p^k)` for
positive `k`. It also supplies a reduction of the full prime-power
formula to the remaining lower bound `p^(k−1) | λ(p^k)`.

`math/carmichael-prime-square.elf` proves `λ(p²)=p(p−1)` for every
prime. Its linear power expansion shows that `1+p` has a unit
power at exponent `p` modulo `p²`. It is itself a unit and cannot
have order one, so its exact order is `p`. The checked example
constructs the order of four modulo nine.

`math/odd-prime-power-lift.elf` proves the precise lifting step for
an odd prime `p`. When `p` divides `x`, the power `(1+x)^p`
equals `1+px` plus a multiple of `px²`. The proof reads the first
three coefficients of a verified Pascal row. At exponent `p^k`,
the offset of `(1+p)^(p^k)` from one is exactly `p^(k+1)` times
a coefficient coprime to `p`.

`math/carmichael-odd-prime-power.elf` uses that valuation to prove
that `1+p` has order `p^k` modulo `p^(k+1)`. Together with the
primitive-root contribution `p−1`, this gives
`λ(p^(k+1)) = φ(p^(k+1)) = (p−1)p^k` for every odd prime and
every natural `k`.

`math/carmichael-two-squares.elf` proves that the square of any
odd natural is one modulo eight. Repeated squaring then shows that
the offset of an odd base raised to `2^(k+1)` from one is a
multiple of `2^(k+3)`. For the base five, the proof gives the exact
valuation: the offset of `5^(2^k)` is `2^(k+2)` times an odd
coefficient.

`math/carmichael-two-powers.elf` proves that five has exact order
`2^k` modulo `2^(k+2)`. Combining this witness with the common
power bound for all odd bases gives `λ(2^k)=2^(k−2)` for every
`k ≥ 3`. The builder uses this smaller exponent to certify the
bounded unit list. Checked examples construct `λ(8)=2` by this
formula and give the exact odd coefficient three in `5²−1=8·3`.

## Evaluating the Carmichael formula from a factorization

`math/carmichael-prime-formula.elf` evaluates the closed prime-power
formulas using only natural arithmetic. Its separate agreement
theorem identifies each local result with the Carmichael exponent
defined by the full unit list.

`math/carmichael-factor-groups.elf` collects all occurrences of the
first prime from a supplied checked factorization, even when factors
are interleaved. The output records the grouped prime power, the
remaining factorization, the exact product, their coprimality, and
the strict decrease to the remaining modulus.

`math/carmichael-factorization-formula.elf` evaluates the
Carmichael exponent by folding LCM over the grouped prime-power
formulas. `nat-cf-factorization-compute` takes a checked prime
factorization, and `nat-cf-factorization-compute-modulus` obtains
one with the existing factorization algorithm. Both entry points
use arithmetic and factorization alone. The separate
`nat-cf-factorization-agree` theorem uses the unit-based
specification to certify the result, and the uniqueness theorem
makes the arithmetic value independent of transcript order.
Checked examples cover the empty factorization of one and the
interleaved transcript `2,3,2,3,2` for `λ(72)=6`.

## Primitive roots at odd prime powers

`math/modular-order-product.elf` extends the coprime-order product
law to every positive modulus. It also proves that exact order is
preserved by congruence and gives an inverse certificate, hence
coprimality, from a positive power congruent to one.

`math/odd-prime-power-primitive.elf` constructs a primitive root
modulo `p^(k+1)` for every odd prime `p`. It raises a primitive
root modulo `p` to `p^k` and proves that the resulting residue has
exact order `p−1` at the larger modulus. The lifting argument only
needs divisibility of its offset. Multiplying this element by the
principal unit `1+p` combines the coprime orders `p−1` and
`p^k`. The returned canonical residue has exact order
`φ(p^(k+1))` and a unit certificate. Checked examples recover two
as a primitive root modulo three and construct eight as the order-two
component modulo nine.

## Bounded powers and primitive residues

`math/modular-power-injective.elf` proves that two congruent
powers below an exact order have equal exponents. If the exponents
differed, cancellation would make the positive difference a
smaller unit exponent.

`math/modular-power-bijection.elf` tabulates the canonical powers
of a base whose exact order is the totient. It indexes the powers
by bounded exponents and their images by the existing bounded unit
ranks. The table is square and injective, so it has a certified
inverse lookup. `nat-modular-unit-log` returns the unique bounded
exponent for any bounded unit. Examples cover moduli four and one.

`math/modular-power-order.elf` proves the exact order formula
`ord(a^k) = ord(a)/gcd(k,ord(a))` at every positive modulus,
including the zeroth power. The proof returns certificates for the
gcd, the quotient, and the resulting exact order.

`math/modular-primitive-ranks.elf` proves that a bounded power of
a totient-order base is primitive exactly when its exponent is
coprime to the totient. The resulting ranking and unranking
theorems are total and unique on their respective domains. They
identify the primitive bounded residues with the finite ordinals
below `φ(φ(m))` whenever such a base is available. The checked
example ranks the unique primitive residue modulo four.

`math/cyclic-unit-double.elf` lifts a bounded generator modulo an
odd cyclic modulus `m` by imposing residue one modulo two.
The order of the CRT lift is the LCM of one and the original order,
and the totient of `2m` is the totient of `m`. This supplies a
bounded primitive root for every doubled odd prime power. The
checked example constructs five modulo six.

## Which unit groups are cyclic

`math/cyclic-unit-totient-gap.elf` compares the arithmetic
Carmichael value with Euler's totient. A gap in either factor of a
coprime product persists in the product. When both factor totients
are even, half their product is already a common multiple of the
two factor exponents, giving a strict gap. Powers of two starting
at eight also have a strict gap. A modulus with a strict gap has no
unit of totient order.

`math/cyclic-unit-odd-class.elf` groups the first prime of an odd
modulus into a full prime power. The odd cofactor is either one or
has even totient, giving the strict-gap obstruction when there is
a second prime group.

`math/cyclic-unit-classification.elf` classifies every positive
modulus from its prime factorization. A bounded primitive root
exists exactly at modulus one, two, four, an odd prime power, or
twice an odd prime power. These are also exactly the moduli where
`λ(m)=φ(m)`. The positive cases return shape certificates and
admit the checked root constructor. The other cases carry strict
Carmichael gap certificates. Examples classify six as cyclic and
certify gaps at eight, twelve, and fifteen.

## Sign and power coordinates at powers of two

`math/two-power-unit-sign.elf` defines the coordinates of a unit
modulo `2^(k+2)` as a sign and an exponent below `2^k`.
The sign is detected modulo four because five is one modulo four,
whereas the negative sign is three. After cancelling a common sign,
the exact order of five makes the bounded exponent unique.

`math/two-power-unit-bijection.elf` identifies the count of bounded
units with twice the order of five. A square rank map from sign and
exponent pairs into units is injective, so it is onto. Its certified
inverse `nat-ts-unit-decompose` returns the unique coordinates of
any bounded unit. The checked example decodes three as minus five
and seven as minus one modulo eight.

`math/two-power-unit-multiplication.elf` proves that coordinate
multiplication multiplies the signs and adds the exponents modulo
the order of five. This identifies the unit group modulo
`2^(k+2)` with the direct product of a cyclic group of order two
and a cyclic group of order `2^k`. The checked multiplication
example squares five modulo eight and reduces the resulting exponent
two to zero.

## Multiplicative coordinates at arbitrary moduli

`math/crt-unit-multiplication.elf` certifies that the CRT bijection
on bounded units preserves multiplication. A product of two CRT
triples consists of the canonical unit product at the full modulus
and the canonical unit products at its two factors. The checked
example squares five modulo six and verifies both projections.

`math/unit-coordinate-layout.elf` builds a cyclic-factor layout
for every positive modulus from a checked prime factorization. An
odd prime-power leaf is one cyclic exponent, and a power of two
starting at four is a sign and a cyclic exponent. The modulus two
has a single order-one coordinate. Coprime products pair layouts,
and the modulus one supplies the empty tuple.

`math/unit-coordinate-bijection.elf` gives total encoding of
bounded units and decoding of valid coordinates. Projection and
lifting handle product nodes. Bounded power logarithms and the
sign decomposition handle the leaves. The uniqueness theorems
verify both round trips.

`math/unit-coordinate-multiplication.elf` proves that these
coordinates give the product of the cyclic factors as a group:
multiplication adds each exponent modulo its cyclic order,
multiplies each sign, and combines coprime components by CRT. The
checked example encodes and decodes five modulo twelve in the
factors modulo four and three, then verifies that its square has
the identity coordinates.

## Counting roots of unity in unit groups

`math/modular-cyclic-root-count.elf` counts the exponents killed
by multiplication by `d` in a cyclic factor of order `N`.
Writing `g=gcd(d,N)`, the killed exponents below `N` are
exactly `j(N/g)` for `0 ≤ j < g`. The two rank directions are
total and unique.

`math/modular-sign-root-count.elf` verifies the order-two factor.
The positive sign always survives exponentiation to one, and the
negative sign survives exactly for even exponents.

`math/modular-unit-root-criteria.elf` proves that a bounded unit
has `d`th power congruent to one exactly when all its coordinates
are killed. At a cyclic factor the order divides the product of
the exponent and the coordinate. At a signed factor the sign must
also be killed. The pair case uses CRT in both directions.

`math/modular-unit-root-count.elf` constructs the product of
`gcd(d,N)` over all cyclic component orders `N`. The proof
exhibits a total bijection between the ordinals below that
product and the bounded units whose `d`th power is one.
For modulus one the empty product counts its sole unit.
The result also covers `d=0`, when every unit qualifies.

`math/modular-unit-exact-count.elf` counts the units of each
positive exact order `d` by classifying the roots in the gcd
product. The scan retains each root whose computed order equals
`d` and records a distinct order for each skipped root. The
filtered ordinal is in bijection with the units of exact order
`d`. Checked examples cover order two modulo four and order one
modulo one. This algorithm computes the cardinality by scanning
the root ranks.
The same file certifies the divisor-order partition of the roots
of a positive exponent. Each root has a unique exact order dividing
the exponent, and every unit of such a divisor order is a root.

## Möbius inversion of the modular census

`math/modular-mobius-linear.elf` proves the signed finite-sum
identity behind inversion. A weighted sum of row evaluations
equals evaluation against the weighted row aggregate. Computing
the aggregate by columns gives the same vector, and a column
aggregate with one entry equal to one and all others zero selects
the corresponding exact count.

`math/modular-mobius-inversion.elf` builds exact-order counts,
root counts, and the divisor indicator matrix up to a supplied
bound. Its conditional inversion theorem identifies the largest
exact-order count from the weighted root counts, given numerical
divisor-census equality and coefficient cancellation.

`math/modular-mobius-coefficients.elf` builds the arithmetic
Möbius weights and proves cancellation from certificates that
identify each weighted column sum with the corresponding
arithmetic divisor sum. Together with the numerical census
equality, this recovers `E(n) = Σ_{q|n} μ(n/q) R(q)`, where
`E` counts exact order and `R` counts roots.
The checked example supplies both certificates for order two
modulo four. The general theorem takes numerical census
equality and coefficient reindexing as inputs.

`math/modular-divisor-fibers.elf` concatenates just the exact-order
ordinals whose orders divide a positive exponent. It ranks and
unranks bounded units in that sum, with unique rank within their
exact order. `math/modular-divisor-cardinality.elf` proves that
these ranks and the power-root ranks are in bijection and have
equal cardinality.

`math/modular-divisor-census.elf` turns that equality into the
numerical divisor census `R(q) = Σ_{e|q} E(e)` for every positive
modulus and exponent. The indicator matrix therefore sends the
vector of exact counts to the vector of root counts through any
finite bound. The example counts the two square roots of one
modulo six. The Möbius inversion theorem in this file takes
only the coefficient reindexing certificate in addition to
the certified census, incidence and weight data.

`math/modular-mobius-reindex.elf` constructs the column
reindexing certificate for every positive bound. In a column
whose order `e` divides the bound `n`, the contributing
rows `e | q | n` correspond bijectively to the divisors
`n/q` of `n/e`. The proof enumerates the contributing
quotients and shows that the column dot product equals the
Möbius sum over that list. A column with `e ∤ n` has no
contributing rows and evaluates to zero. The query at bound
six verifies the target coefficient and all proper columns,
including the nondivisors four and five.

`math/modular-mobius-power-weights.elf` proves that for a
positive prime power `p^k`, the only possible nonzero
Möbius weights occur at `p^k` with weight one and at
`p^(k−1)` with weight minus one. The pointwise lookup theorem
identifies the weight at any supplied divisor with the arithmetic
Möbius value of its quotient.

`math/modular-mobius-composition.elf` combines the numerical
divisor census and the checked column reindexing. For every
positive modulus and target order `n`,
`nat-modular-mobius-build` returns the signed sum
`Σ_{q|n} μ(n/q) R(q)`, the natural number of units of exact
order `n`, and a proof that they agree under the natural-to-integer
embedding. It builds the censuses, incidence, and weights from
the modulus and order alone. The examples give one unit of
order two modulo four, one unit of order one modulo one, and
zero units of order four modulo one.

`math/modular-prime-power-sum.elf` proves that the Möbius sum
for a positive prime power is the root count at that power minus
the root count at the preceding power. It computes the two
contributions from the checked weight support and divisor lookup.

`math/modular-exact-prime-power.elf` gives an arithmetic path
for this exact-order count. Given the consecutive exponents
`p^k` and `p^(k−1)`, it evaluates the two gcd products on one
unit layout and subtracts, with no root-ordinal scan in the
counting routine. `nat-mep-fast-correct` proves agreement with
the census for a supplied prime and consecutive-power witnesses.
An existing layout can be passed directly, or the routine can
compute the consecutive powers from the prime and exponent.
Checked examples give one unit of order two modulo four and
zero units of order four modulo four.

`math/modular-order-selectors.elf` proves that a power depends
only on the exponent modulo the base's exact order. For coprime
orders `a` and `b`, CRT gives two exponents with residues
`(1,0)` and `(0,1)` modulo `(a,b)`. Applied to an element of
order `ab`, these selectors give elements of orders `a` and
`b` respectively.

`math/modular-order-unit-product.elf` proves that normalized
multiplication is a bijection from pairs of bounded units of
the coprime orders to bounded units of their product order.
The selector powers give a factorization of every product-order
unit and determine both factors uniquely.

`math/modular-order-product-count.elf` lifts the unit bijection
to the certified exact-order rank ordinals. At every positive
modulus, the count of units of order `ab` is the product of the
counts at `a` and `b` when those positive orders are coprime.
The theorem applies equally when one or both of the counts is
zero. The examples verify the selectors for orders two and
three and the numerical count for orders one and two modulo
three.

## Factorized exact-order count

`math/modular-order-factorized.elf` computes the number of units
of any positive requested order. It groups the order
factorization into coprime prime powers. For each group it
evaluates the gcd-product root count at the group power and its
preceding power in the same supplied unit layout, subtracts,
and multiplies the resulting counts. The empty factorization
returns one. The arithmetic transcript certifies exactly two
gcd-product evaluations per group. The counting fold does not
enumerate residues, root ordinals or exact-order scans. The
convenience entry point constructs the unit layout and
factorization before running this fold. A supplied layout and
factorization can be reused directly.

`math/modular-order-factorized-correct.elf` certifies that every
arithmetic result has an exact-order scan with the same count.
This separate verification uses the prime-power difference
formula and coprime-order multiplicativity. The checked examples
cover two grouped factors at order six modulo three, the empty
factorization at order one, and a certified nonzero count at
order two modulo four.

`math/modular-order-count-unique.elf` proves that any two
certified exact-order scans at the same modulus and order give
the same count, even when they use different unit layouts.
Consequently the factorized evaluator agrees with any supplied
scan. The example compares the empty layout modulo one with a
CRT pair of two trivial layouts.

## Units of maximal order

`math/modular-maximal-order-witness.elf` constructs a bounded
unit of order `λ(m)` from the grouped Carmichael formula for
each positive modulus. It uses a local witness at each prime
power and lifts their orders through CRT. Every unit order
divides `λ(m)`, so this attained order is the maximum.

`math/modular-maximal-order-count.elf` computes `λ(m)` and the
unit layout from a shared factorization of `m`, then factors
`λ(m)` to count the units that attain it. If the cyclic component
orders are `N_i` and `R(d) = ∏_i gcd(d,N_i)`, the count is
`∏_{p^k ∥ λ(m)} (R(p^k) − R(p^(k−1)))`.
The empty product gives one. The counting fold evaluates gcd
products and differences. Verification is separate and certifies
the Carmichael exponent, the exact-order census at its computed
count, and positivity of the count. The examples give one
maximal-order unit modulo four and three modulo eight.

`math/modular-maximal-arithmetic.elf` computes the same
maximal-order count using only arithmetic data. The modulus
factorization determines the Carmichael exponent and the
component orders in one fold. An odd prime-power component
contributes its totient order, a modulus-two component
contributes order one, and a modulus-`2^j` component with
`j ≥ 2` contributes orders `2` and `2^(j−2)`. Factoring the
computed exponent gives the preceding gcd-product difference
formula. Neither arithmetic fold constructs units, generators,
discrete logarithms, or a unit layout.

`math/modular-maximal-arithmetic-correct.elf` realizes the
arithmetic shape as a checked unit layout and transports its
root evaluations and exact-order count to the certified
maximal-order evaluator. This verification is separate from
the numeric entry point. Executable examples count three
maximal-order units modulo eight, one modulo one, and eight
elements of order twelve in the arithmetic shape for
`C4 × C6`. A separate example realizes the maximal-order count
certificate modulo four.

## Arithmetic root counts and extreme cases

`math/modular-arithmetic-root-count.elf` computes the number of
bounded unit solutions of `x^d = 1` as `∏_i gcd(d,N_i)` from
the arithmetic cyclic component orders `N_i`. It accepts any
natural exponent, including zero, and constructs no unit layout
in the numeric routine. A separate theorem realizes the arithmetic
shape as a layout and supplies the existing certified root count.
The arithmetic profile also reports whether `λ(m)` divides
`d` and whether `gcd(d,λ(m))` is one.

`math/modular-root-extremes.elf` proves that all units are roots
exactly when `λ(m)` divides `d`. Any failure is witnessed by a
bounded unit of exact Carmichael order whose nonzero Euclidean
remainder precludes it from being a root. Only the identity is
a root exactly when `gcd(d,λ(m)) = 1`. When the gcd is larger,
the proof constructs a nonidentity root of that exact order.

`math/modular-root-singleton-count.elf` proves that the arithmetic
root count is one exactly when the exponent is coprime to
Carmichael. The examples cover the singleton modulo four at
exponent one, a nonidentity square root modulo four, the full root
set modulo eight at exponent two, and exponent zero modulo one.

## General unit power equations

`math/modular-linear-congruence.elf` decides
`d e ≡ a (mod N)` for a positive cyclic order `N). The gcd
`g = gcd(d,N)` must divide the target. A nonzero remainder
certifies impossibility. Otherwise the solver reduces by `g`,
takes a modular inverse, and computes the first solution below
the stride `N/g`.

`math/modular-linear-congruence-ranks.elf` proves the exact
cyclic solution count. The ranks `j < g` correspond bijectively
to the exponents `base + j(N/g)` below `N`. Checked examples
cover two solutions modulo six, a rejected target with the same
stride, and the zero-multiplier case.

`math/modular-unit-equation-coordinates.elf` proves that the
coordinate equations are equivalent to the original congruence
`x^d ≡ a (mod m)`. On a signed component, an even power has
two preimages of the positive sign and none of the negative
sign. An odd power has one preimage of either sign. The cyclic
exponent in that component follows the same gcd rule as an
ordinary cyclic factor. CRT nodes multiply the two counts.

`math/modular-unit-equation-sign.elf`,
`math/modular-unit-equation-solver.elf`, and
`math/modular-unit-equation-ranks.elf` construct the sign and
product ranks and preserve a specific failing component when
an equation has no solution.

`math/modular-unit-equation.elf` exposes the counted decision
for positive moduli, natural exponents, and bounded unit targets.
For a solvable equation it gives a bijection between the
returned bounded ordinal and the solution residues. For an
unsolvable equation it returns zero and a certificate that
refutes any proposed solution. A supplied-layout entry point
reuses that layout. The examples count two square roots of four
modulo five and reject three as a square modulo eight.

`math/modular-unit-equation-normalize.elf` accepts any natural
target coprime to the positive modulus. It reduces the target
to a bounded unit, reuses the canonical solution ranks, and
transports solution and rejection proofs back to the original
target. The example solves the square equation with raw target
nine modulo four and checks a rank round trip.

`math/modular-unit-equation-arithmetic.elf` takes a component
order shape and a bounded target coordinate. It computes a
cyclic count by taking a gcd and testing one remainder. The
sign count uses parity, and the product combines the counts.
This routine constructs neither unit layouts nor modular
inverses or solution ranks. Its examples count eight preimages
of `(2,+,0)` under squaring in `C4 × (C2 × C2)` and reject
the corresponding negative sign.

`math/modular-unit-equation-arithmetic-correct.elf` proves that
the arithmetic count agrees with the semantic solver whenever
the shape and coordinate have a checked unit-layout
realization. It transports either the exact ranked solution
certificate or the zero count with refutation to the arithmetic
cardinality. The example verifies the arithmetic count of two
square roots of one modulo four.

### Kernel and image of unit exponentiation

For every positive modulus m and natural exponent d,
`math/modular-exponent-image-count.elf` computes the image size I
and kernel size K of the map `x ↦ x^d` on bounded units.
A cyclic component of order n contributes `gcd(d,n)` to K
and `n/gcd(d,n)` to I. Signed and CRT components combine their
sizes by multiplication. The calculation uses the cyclic layout and
gcd splits. `nat-mui-count-kernel` connects it to the certified count
of d-th roots of one, and `nat-mui-count-totient` proves
`φ(m) = I × K`.

`math/modular-exponent-image-ranks.elf` ranks attainable coordinates
by the quotient of each cyclic target by its component gcd. In
`math/modular-exponent-image.elf`, `nat-mui-unit-image-witness` sends
each ordinal below I to an attained bounded target and a modular
preimage. `nat-mui-unit-rank-build` sends a bounded unit target with
a known preimage back to its image ordinal. Functionality and
injectivity give an exact bijection. Both ranking and unranking
supply the existing exact fiber plan at size K. Its solution
ranks biject with all preimages of the selected target. The executable
example checks that squaring modulo four has one image value, the
residue 1, and two preimages in its fiber.

### Power automorphisms of modular units

`math/modular-power-automorphism.elf` proves that taking the
d-th power is an automorphism of the bounded units modulo each
positive m exactly when d is coprime to the Carmichael exponent
λ(m). `nat-modular-power-automorphism` constructs an inverse
exponent in the coprime case. Otherwise it exhibits distinct units
with the same power, one of them the identity.

The power map preserves multiplication, and composing two power
maps multiplies their exponents. Exponents congruent modulo λ(m)
give the same map. Both composition orders with the constructed
inverse give the identity. The inverse certifies injectivity and
surjectivity, and `nat-mpa-image-size` identifies the corresponding
kernel size as one and the image size as the totient. The executable
queries check cubing and squaring modulo four.

### Counting the power automorphisms

`math/modular-power-classes.elf` classifies power maps on bounded
units modulo positive m by their exponents modulo λ(m). A unit of
exact order λ(m) suffices to test equality of the maps. The theorem
applies to all natural exponents and gives a unique bounded unit
representative for each automorphism that arises from a power map.

The representatives inherit the totient ranks modulo λ(m), giving
exactly φ(λ(m)) distinct power automorphisms. Composition corresponds
to multiplication of the representatives modulo λ(m), and the
identity corresponds to the residue of one. The executable example
checks the count of two modulo five and the arithmetic for composing
the cubing class with itself. Three squared reduces to one modulo four.

`math/modular-power-class-group.elf` verifies the group structure of
these classes. The correspondence sends a canonical class to its
bounded unit modulo `λ(m)`, and the class builder sends that unit
back to its power map. Equality of maps is detected by the test
unit of order `λ(m)`. The group identity corresponds to the residue
of one. The inverse builder reduces the inverse exponent and
checks both composition orders at this identity. The module also
checks associativity and both identity laws for the canonical
products, so the correspondence is an isomorphism of groups.
The modulus-one example includes the zero representative of its
unique class and its inverse.

`math/modular-power-involutions.elf` decides whether every power
automorphism squares to the identity, including the identity itself.
This holds exactly when `λ(λ(m))` divides two. In the positive case,
every exponent class has the identity square and its automorphism
acts as its own inverse. In the negative case, the procedure uses a
unit of order `λ(λ(m))` as the exponent class and a unit of order
`λ(m)` as the input. It produces two checked applications of the
automorphism whose final residue is distinct from the input.

`math/carmichael-divides-two.elf` proves that `λ(n)` divides two
exactly when the positive modulus n divides 24. The prime-power
proof permits the powers 2, 4, and 8 and the odd prime power 3.
The checked factorization combines their divisibility certificates
using coprimality and the least common multiple law.

Consequently every power automorphism modulo m squares to the
identity exactly when `λ(m)` divides 24.
`nat-modular-power-involutions-24` decides this by dividing 24 by
the first Carmichael value. It returns a divisibility certificate
and the positive involution theorem, or a nonzero remainder and
a concrete power automorphism whose square moves a bounded unit.

`math/carmichael-divides-24.elf` gives a prime-power classification
of the positive moduli whose Carmichael exponent divides 24. The
grouped prime factorization must obey all of these constraints.

- The exponent of 2 is at most 5.
- An odd prime appearing to the first power must have `p − 1` dividing 24.
- The only allowed repeated odd prime power is `3²`.

The forward theorem extracts a certificate for every group in the
factorization. The converse constructs the divisibility certificate
by combining the local Carmichael values with least common multiples.
The decision checks both outcomes, with 9 accepted and 25 rejected
in the executable examples.

`math/carmichael-finite-primes.elf` makes the prime support explicit.
The positive moduli with `λ(m) | 24` are exactly those whose grouped
factorization uses only 2, 3, 5, 7, and 13, with maximum exponents 5,
2, 1, 1, and 1, respectively. The proof halves the predecessor of an
odd prime, checks the six possible divisors of 12, and eliminates
the composite candidates 9 and 25. The finite-list certificate and
the Carmichael divisibility certificate can each be constructed
from the other. The executable classifier accepts 13 and rejects 11.

Exactly **144 positive moduli** satisfy `λ(m) | 24`.
`math/carmichael-finite-moduli-count.elf` checks the mixed-radix
ordinal for the five exponent bounds, with radices 6, 3, 2, 2, and 2.
`math/carmichael-finite-moduli-split.elf` proves uniqueness of the
complete power of a prime dividing a modulus and extracts that
power from a grouped finite factorization.
`math/carmichael-finite-moduli-bijection.elf` then pairs each eligible
modulus with one ordinal below 144. Ranking removes the five primes
and proves the remaining cofactor is one. Unranking builds an
eligible modulus from the five digits. Uniqueness of the split
certificates and the mixed-radix representation give both
directions of the bijection.

`math/modular-power-involution-count.elf` counts the power
automorphisms modulo m whose square is the identity. Their canonical
exponents are exactly the square roots of one among units modulo
`λ(m)`. The existing gcd-product root solver supplies the numeric
count and the bijection with finite ordinals. Fixing the test unit of
order `λ(m)` after two applications suffices to certify the square
as the identity.

`math/modular-power-order-two-count.elf` removes the identity ordinal
and verifies the compressed ranks. Thus the count of power
automorphisms of exact order two is one less than the root count.
The arithmetic evaluator computes this predecessor from the
factorized root count. The modulo-five examples check two classes
squaring to identity and one class of exact order two.

`math/modular-power-exact-order.elf` handles every positive order
of a power automorphism. Iterating the d-th power map k times raises
a unit to the exponent `d^k`. The iteration acts as the identity
exactly when the multiplicative order of d modulo `λ(m)` divides k.
When divisibility fails, the proof constructs an input of exact
order `λ(m)` that the iterate moves.

The exact-order unit census modulo `λ(m)` transfers to ranks for
power automorphisms of the requested order. The factorized evaluator
counts them using root counts and the prime powers in the requested
order. Its verification connects the resulting number to the
semantic ranks. Callers can reuse a Carmichael unit layout across
queries for different orders. The executable modulo-five examples give one class
of order two and zero classes of order three.

`math/modular-power-orbits.elf` proves that a unit of multiplicative
order e modulo m has orbit length equal to the multiplicative order
of the automorphism exponent d modulo e. It constructs the first
positive return, proves that every return time is a multiple of the
period, and computes the pairwise distinct points at finite positions
before that return.

`math/modular-power-fixed-points.elf` counts units fixed after k
applications by counting roots of one modulo m at exponent
`d^k + λ(m) − 1`. The nonnegative exponent handles the
modulus-one case, even when d is zero. Both directions of the root
correspondence are checked, and the arithmetic root census gives
unique ranks for the fixed units. Cubing modulo five fixes two
units after one application and four after two applications.

The cycle modules give the disjoint cycle count at each exact unit
order. For a positive divisor e of `λ(m)` and a power automorphism
with canonical exponent d, all units of order e form an invariant
finite census. `math/modular-power-cycle-actions.elf` checks order
preservation, and `math/modular-power-cycle-table.elf` builds the
forward and inverse permutations on the census ranks.

`math/modular-power-cycle-decomposition.elf` constructs the disjoint
cycles and proves that each has length `ord_e(d)`. In particular,
the number of units of exact order e is the number of those cycles
times `ord_e(d)`. The theorem also applies when the census is empty.
The executable example checks the singleton cycle at modulus one.

`math/modular-power-global-cycles.elf` combines the cycle
decompositions over the divisor orders of `λ(m)`. The global point
ranks cover every bounded unit, and the list of cycle lengths gives
one entry for each cycle. The lengths sum to the size of the unit
census. A multiplicity query counts the cycles of any proposed
length.

`math/modular-power-global-cycle-owners.elf` checks disjointness
explicitly. Each bounded unit has a unique global cycle ordinal,
and every cycle ordinal provides a bounded representative. The
modulus-one example runs the global construction, queries the
multiplicity of length one, and decodes its sole cycle.
