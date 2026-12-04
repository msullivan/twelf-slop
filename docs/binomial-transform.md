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
