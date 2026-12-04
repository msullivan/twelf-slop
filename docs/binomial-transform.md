# Finite binomial transform

For an integer sequence of length (N), the forward transform has
coefficient (y_n=sum_{j=0}^{n}inom{n}{j}x_j) for every (0le n<N).
`bt-transform-dot` proves this equation against the same Pascal rows
used in the checked binomial arithmetic. Its proof splits each successor
Pascal row into its zero-padded and shifted predecessor rows.

`bt-transform-forward` transforms the tail recursively, then takes its
prefix sums with the original head as accumulator. The output includes
that head followed by these prefix sums. `bt-transform-backward` recovers
the transformed tail by consecutive differences, then inverts that tail.
Both directions are total and functional for arbitrary finite integer
rows, including the empty row. `bt-roundtrip` computes both orders of
application and gives equality witnesses back to the original sequence.

The checked example maps `[2,-1,3]` forward to `[2,1,3]` and backward
to `[2,-3,7]`, and checks degree two in the forward Pascal dot product.
[Transform and inverse](../math/binomial-sequence-transform.elf)
[Pascal specification and round trips](../math/binomial-sequence-coefficients.elf)
[Pascal rows](../math/binomial-rows.elf)

## Closed inverse formula

For every (0le n<N), the inverse coefficient is
(x_n=sum_{j=0}^{n}(-1)^{n-j}inom{n}{j}y_j).
The alternating dot starts with the sign of the degree and reverses it
after each weight. `bi-dot-build` evaluates this signed dot directly.
`bi-closed-inverse` independently runs the difference-based inverse,
builds the standard Pascal row and its alternating signed evaluation,
and proves that the two resulting coefficients agree.

The proof expands a signed dot against consecutive differences into
a dot against right endpoints and an opposite-signed dot against left
endpoints. Combining those two dot products uses the successor Pascal
row recurrence. The example checks the odd and even inverse coefficients
(-3) and (7) for `[2,-1,3]`.
[Signed dot operations](../math/binomial-inverse-dot.elf)
[Closed formula and example](../math/binomial-inverse-formula.elf)

## Newton interpolation

`ni-interpolate` takes (N) consecutive integer samples starting at
argument zero. It constructs (N) Newton coefficients and a certificate
that the expansion evaluates to every supplied sample.
`ni-difference-coefficient` identifies coefficient (k) with the
initial value of the (k)-fold forward-difference row.

`ni-eval-build` evaluates (sum_{k=0}^{N-1}c_kinom{n}{k}) for any
natural (n), including arguments outside the sample range. Missing
weights and coefficients count as zero. Given two coefficient rows of
the specified sample width, `ni-interpolation-unique` proves that
agreement with all supplied samples determines the coefficient row.
`ni-extrapolation-unique` then proves equality at every natural argument.
The checked sample row `[2,-1,3]` has coefficients `[2,-3,7]` and
evaluates to (14) at argument (3).
[Newton evaluation and existence](../math/newton-interpolation.elf)
[Uniqueness, forward differences, and example](../math/newton-interpolation-unique.elf)

## Forward differences of Newton expansions

For a coefficient row (C) with tail (T), the successor evaluation
satisfies (F_C(n+1)=F_C(n)+F_T(n)). The empty row has itself as its
tail. `nd-eval-step` proves this via Pascal's recurrence, including
arguments beyond the coefficient width.

`nd-difference-realize` proves that dropping one coefficient per
difference order yields the exact expansion for the iterated forward
difference. Its conclusion uses the ordinary recursive definition
(Delta^{k+1}F(n)=Delta^kF(n+1)-Delta^kF(n)).
`nd-difference-build` constructs a value at every order and natural
argument, and `nd-difference-unique` proves that value is unique.

For a width-(d+1) row, the difference of order (d) is exactly its
last coefficient, independent of the argument. Every difference of
larger order is zero. Thus the threshold is exact when the last
coefficient is nonzero. The checked example uses `[2,-3,7]` and gives
order-two value (7) and order-three value zero at argument (3).
[One-step Pascal identity](../math/newton-difference-step.elf)
[Iteration, vanishing, and exact top value](../math/newton-forward-differences.elf)

## Translation of Newton expansions

`ns-shift-build` constructs a coefficient row (C') of the original
width for any natural offset (h). `ns-shift-values` constructs the
equal evaluations (F_{C'}(n)=F_C(n+h)) at any natural (n).
`ns-shift-coefficient` independently computes coefficient (j) by
evaluating the original coefficient suffix starting at (j) at the
shift offset. It proves the exact convolution
(C'_j=sum_i inom{h}{i} C_{j+i}), with the sum restricted to the
finite suffix and weights outside a Pascal row treated as zero.

`ns-shift-samples` starts from a finite sample row and produces the
original and shifted Newton coefficients and the shifted sample row.
`ns-shift-sample-at` identifies each resulting sample with evaluation
of the original expansion at the translated argument. The checked
example shifts coefficients `[2,-3,7]` by two, obtains `[3,11,7]`,
checks the degree-one convolution, and compares values at arguments
one and three.
[Coefficient addition and one-step translation](../math/newton-shift-step.elf)
[Exact convolution, shifted samples, and example](../math/newton-shift.elf)

## Newton multiplication

`np-product-build` constructs the Newton coefficients for pointwise
multiplication of two integer expansions. The output width is the
predecessor of the sum of the input widths, with width zero for two
empty inputs. For nonempty inputs of widths (a+1) and (b+1), this
gives coefficients through degree (a+b). `np-product-eval` proves
that the output evaluates at every natural argument to the product
of the two input evaluations.

The coefficient algorithm computes the constant coefficient as the
product of the two constant coefficients. It computes the remaining
coefficients from the discrete product rule
(Delta(FG)(n)=(Delta F)(n)G(n+1)+F(n)(Delta G)(n)).
Both recursive products have a smaller total input width.

For every in-range degree (k), `np-product-coefficient` independently
evaluates the closed sum
(c_k=sum_{j=0}^{k}(-1)^{k-j}inom{k}{j}F(j)G(j))
and proves equality with the constructed product coefficient. Its
certificate includes separate evaluations of the two factors and the
exact integer product at every sampled argument. The checked example
squares the basis term (inom{n}{1}), obtains coefficients
`[0,1,2]), and verifies the degree-two signed sum.
[Product construction and evaluation](../math/newton-product.elf)
[Closed coefficient formula and example](../math/newton-product-coefficients.elf)

### Leading coefficient and exact degree

For rows with last coefficients $a_d$ and $b_e$ at degrees $d$
and $e$, `nt-product-top` proves that the coefficient at degree
$d+e$ in their fitted-width product is
$\binom{d+e}{d}a_db_e$. The proof follows the product computation.
Translation preserves the last coefficient, and Pascal's recurrence
combines the two terms of the discrete product rule.

`nt-exact-degree` constructs the product from nonzero input last
coefficients and certifies that its last coefficient is nonzero. The
positivity proof ranks an explicit fixed-weight word to witness that
$\binom{d+e}{d}$ is positive. With the forward-difference theorems
above, the difference of order $d+e$ is therefore nonzero at every
natural argument, and every higher difference vanishes. The checked
examples square $\binom{n}{1}$ and multiply it by the constant $-2$
in both orders.
[Leading-coefficient formula](../math/newton-product-top.elf)
[Exact degree and examples](../math/newton-product-degree.elf)

### Positive products of two basis terms

The product of basis terms $\binom{n}{a}$ and $\binom{n}{b}$ has
coefficient $\binom{k}{a}\binom{a}{k-b}$ at degree $k$ when $k\ge b$,
and coefficient zero when $k<b$. The binomial counts themselves
handle other impossible weights. For a fixed union of size $k$,
choose the $a$ elements of the left subset and then the $k-b$
left-only elements within it. The right subset is the complement of
those left-only elements inside the union.

`nu-cover-encode` and `nu-cover-decode` certify these subset
coordinates both ways. `nu-count-closed` proves the equality of the
two-binomial product with the positive recurrence that classifies
each union element as left only, right only, or in both subsets.
`nu-basis-product` proves that this cover-count row is the exact
coefficient row produced by Newton multiplication, by evaluating
the counts and comparing with independently evaluated basis products.
`nu-closed-coefficient` gives the binomial formula and the actual
coefficient at each in-range index. The checked square of
$\binom{n}{2}$ has coefficients `[0,0,1,6,6]`. The degree-three
coefficient uses $\binom{3}{2}\binom{2}{1}=3\cdot2=6$.
[Positive count recurrence](../math/newton-union-count.elf)
[Evaluation against basis products](../math/newton-union-evaluation.elf)
[Agreement with the verified product](../math/newton-union-basis.elf)
[Closed formula and example](../math/newton-union-closed.elf)
[Constructive subset coordinates](../math/newton-union-cover-code.elf)

## Finite sums and antidifferences

For Newton coefficients $C=[c_0,c_1,\ldots]$, prepending a constant
$h$ gives an expansion whose first forward difference is the original
expansion. `na-telescope` checks that the sum over the half-open
interval $[m,n)$ equals the difference of the new expansion's
evaluations at $n$ and $m$. Prepending zero normalizes its value at
zero, so `na-prefix-sum` computes the sum from zero through $n-1$
as the evaluation of that normalized expansion at $n$.

`na-normalized-unique` proves coefficient uniqueness at width $W+1$
from the initial value zero and $W$ consecutive matching first
differences. `na-normalized-value-unique` also compares expansions
of arbitrary widths. Matching first differences through argument
$n-1$ and normalization at zero suffice for equal values at $n$.
If the original last coefficient is nonzero at degree $d$, the
antidifference has that same nonzero coefficient at degree $d+1$.
`na-antidifference-exact` gives the corresponding nonzero leading
difference and all higher zero differences.

For binomial basis terms, `na-hockey-stick` gives the exact natural
count and signed Newton sum for
$\sum_{j=0}^{n-1}\binom{j}{k}=\binom{n}{k+1}$. The checked examples
give six for the sum of degree-one basis values up to argument four
and four for the signed sample row `[2,-1,3]` summed up to argument
three. Both ranges exclude their upper endpoint.
[Interval sums and telescoping](../math/newton-antidifference.elf)
[Normalized uniqueness and exact degree](../math/newton-antidifference-unique.elf)
[Hockey-stick identity and examples](../math/newton-hockey-stick.elf)

## Summation by parts

`nb-parts-build` constructs the summation-by-parts certificate for
any two finite integer Newton expansions and any half-open interval
$[m,n)$. The certificate gives product evaluations at both endpoints
and two separately computed sums. In additive form its equation is

$$
 F(m)G(m)
 +\sum_{k=m}^{n-1} (\Delta F)(k)G(k+1)
 +\sum_{k=m}^{n-1} F(k)(\Delta G)(k)
 =F(n)G(n).
$$

The two summands use the actual coefficient tails and the checked
one-step shift. The proof sums the two terms of the discrete product
rule and telescopes the resulting product difference. Empty
coefficients or an empty interval are allowed. The checked example
uses $F(n)=n$ and $G(n)=n^2$ on $[0,3)$, with sums fourteen and thirteen,
and product endpoint values zero and twenty-seven. A separate example
checks an empty factor on a noninitial interval.
[Summation by parts and examples](../math/newton-summation-parts.elf)

## Finite sums of powers

For natural exponent $d$, the Newton expansion of $n^d$ has
coefficient $k!S(d,k)$ at degree $k$. `ps-scaled-build` constructs
this row from the checked second-kind Stirling row.
`ps-newton-coefficient` connects its actual stored coefficients to
the certified counts of partitions into $k$ blocks.
`ps-power-newton` proves that the row evaluates to the integer
embedding of the actual natural power at every natural argument.

The proof first establishes
$n\bigl(k!\binom{n}{k}\bigr)
 = k\bigl(k!\binom{n}{k}\bigr)+(k+1)!\binom{n}{k+1}$.
It applies that balance to the checked Stirling recurrence and
moves the factorials from the basis values onto the coefficients.

`ps-power-sum` constructs the natural sum of the powers
$0^d$ through $(n-1)^d$ and proves that its integer embedding equals
evaluation of the normalized Newton antidifference. Equivalently,

$$
\sum_{j=0}^{n-1}j^d
=\sum_{k=0}^{d}k!S(d,k)\binom{n}{k+1}.
$$

The checked examples sum the first four squares to fourteen and the
first three zeroth powers to three. The natural exponentiation
convention includes $0^0=1$.
[Factorial-weighted binomial identity](../math/newton-power-weights.elf)
[Evaluation of the falling-factorial expansion](../math/newton-power-evaluation.elf)
[Newton coefficient and evaluation bridge](../math/newton-power-basis.elf)
[Power sums and examples](../math/newton-power-sums.elf)

### Exact power-sum degree and uniqueness

`pd-power-sum-top` proves that the normalized Newton power-sum row
has a positive last coefficient of exactly $d!$ at degree $d+1$.
It uses the checked monicity of the original falling-basis Stirling
row. `pd-power-sum-exact` also gives the difference certificate at
every natural argument. Order $d+1$ gives $d!$, and every higher
order gives zero.

Among coefficient rows of width $d+2$, `pd-power-sum-unique` proves
that normalization at zero and agreement of the first differences
with the actual natural powers $0^d$ through $d^d$ determine the row.
The checked square-sum example has degree three and last coefficient
two, and the uniqueness example uses the first three squared
natural arguments.
[Exact degree and uniqueness](../math/newton-power-sum-degree.elf)

### Rational Faulhaber formulas for the first three powers

For every natural endpoint $n$, the checked rational equalities are

$$
\sum_{j=0}^{n-1}j=\frac{n(n-1)}2,\qquad
\sum_{j=0}^{n-1}j^2=\frac{n(n-1)(2n-1)}6,\qquad
\sum_{j=0}^{n-1}j^3=\frac{(n(n-1))^2}4.
$$

`fh-first`, `fh-second`, and `fh-third` construct the actual natural
power sums, their integer embeddings, the signed evaluations of the
factored numerators, and the rational cross-multiplication equalities.
The proofs compare the Newton coefficient rows of the factored
numerators with the respective power-sum rows scaled by two, six,
and four. This also checks the zero endpoint, where $n-1$ and $2n-1$
are both represented as the signed integer $-1$.
[Affine evaluation and exact division](../math/faulhaber-newton-arithmetic.elf)
[Faulhaber formulas and examples](../math/faulhaber-small.elf)

### Constructing rational monomial coefficients

`fc-rational-build` converts any finite integer Newton coefficient
row into an explicit rational monomial coefficient row of the same
width, in ascending degree order. For width $d+1$, the common
denominator is $d!$. The empty row has denominator one. The conversion
clears each Newton coefficient using the certified quotient $d!/k!$,
then applies the signed first-kind Stirling matrix. Thus numerator
$j$ is $\sum_{k=0}^{d}(d!/k!)c_k s(k,j)$, where $s(k,j)$ is the
signed first-kind Stirling coefficient. The inverse
second-kind matrix and its factorial column scaling identify the
resulting monomial expansion with the original Newton expansion.

`fc-rational-eval` gives exact rational equality at every natural
argument. Monomial evaluation uses the actual natural powers,
integer numerator coefficients, and their common positive
denominator. For example, the Newton row `[2,-1,3]` becomes the
monomial row `[4,-5,3]/2`.

`fc-power-sum-build` builds the rational monomial polynomial for
every natural exponent, independently of the sum endpoint.
`fc-power-sum-eval` proves that evaluation at any natural endpoint
equals the actual finite power sum. The checked first-power example
constructs the coefficients of $(x^2-x)/2$ directly.
[Factorial clearing](../math/newton-monomial-denominator.elf)
[Matrix column scaling](../math/newton-monomial-columns.elf)
[Monomial evaluation](../math/newton-monomial-evaluation.elf)
[Rational coefficient conversion](../math/newton-monomial-conversion.elf)
[General power-sum polynomials and examples](../math/faulhaber-rational-polynomial.elf)

### Leading classical Faulhaber coefficients

`fr-faulhaber-leading` reads the last rational coefficient actually
stored by the generalized builder and proves it equals $1/(d+1)$
for every natural exponent $d$. The proof uses that only the
highest-degree monomial contributes at the highest Newton degree.
Its contribution is scaled by $(d+1)!$, the common denominator,
so cancelling that positive factor leaves numerator $d!$.

For positive exponent $d$, `fr-faulhaber-penultimate` proves that
the coefficient of $x^d$ in the same built polynomial is $-1/2$.
At that degree only the last two monomials contribute. Their
next-to-leading Stirling count is the binomial count of two selected
elements. The proof combines the exact adjacent factorial factors and
the pointed-binomial identity to obtain the signed half by rational
cross multiplication. The checked first-power example verifies both
stored coefficients.
[Leading coefficient](../math/faulhaber-leading.elf)
[Penultimate Stirling contributions](../math/faulhaber-penultimate-matrix.elf)
[Penultimate rational coefficient and example](../math/faulhaber-penultimate.elf)

### The Bernoulli linear coefficient

`fb-bernoulli-build` constructs the generalized Faulhaber polynomial
for every natural exponent $d$, reads its actual linear coefficient,
and gives exact rational equality with

$$
B_d=\sum_{k=0}^{d}(-1)^k\frac{k!}{k+1}S(d,k).
$$

The proof reads the linear column of the signed first-kind matrix.
The falling factorial of degree $k+1$ contributes linear coefficient
$(-1)^k k!$. Certified factorial clearing then gives each summand
with its own denominator $k+1$. The separate
`fb-bernoulli-value-build` computes the displayed rational sum from
the second-kind Stirling recurrence without constructing the monomial
matrix. The checked examples give $B_0=1$, $B_1=-1/2$, $B_2=1/6$, and
$B_3=0$, using the convention $B_1=-1/2$.

`fb-faulhaber-constant` also proves that the actual stored constant
coefficient has numerator zero. This follows by evaluating the
normalized expansion at zero, where the positive monomial powers
vanish. The first-power example checks both low coefficients in
the constructed polynomial.
[Linear falling-factorial coefficients](../math/faulhaber-bernoulli-falling.elf)
[Signed matrix extraction](../math/faulhaber-bernoulli-matrix.elf)
[Exact rational term and sum equalities](../math/faulhaber-bernoulli-rational.elf)
[Bernoulli formula and examples](../math/faulhaber-bernoulli-linear.elf)
[Constant coefficient and polynomial example](../math/faulhaber-constant.elf)
