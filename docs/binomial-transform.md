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
