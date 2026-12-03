# Erdős–Szekeres for finite sequences

Given N entries with a direction for each pair of distinct positions
and N > A·B, the solver constructs a chronological path of length
A+1 with increasing comparisons, or one of length B+1 with decreasing
comparisons. A comparison table can be supplied for any ordered
carrier. The natural-number interface verifies the comparisons and
returns the chosen values.

`erdos-szekeres-order.elf` defines triangular comparison tables and
chronological paths. `erdos-szekeres-ranks.elf` computes the longest
path starting at each position in each direction, gives a path of
each computed length, and proves that a comparison makes the starting
rank strictly decrease along its direction.
[Orders and paths](../math/erdos-szekeres-order.elf) ·
[Starting ranks](../math/erdos-szekeres-ranks.elf)

`erdos-szekeres-product.elf` constructs an injective encoding of
pairs of finite positions. `erdos-szekeres-pairs.elf` either finds a
rank exceeding the corresponding threshold and truncates its path to
the target length, or encodes all pairs into a range of size A·B.
`erdos-szekeres-collisions.elf` rules out equal codes at distinct
positions, since their comparison changes one of the two ranks.
`es-solve` applies the finite pigeonhole principle to the bounded
case, leaving the witnessed path.
[Pair encoding](../math/erdos-szekeres-product.elf) ·
[Bounded ranks](../math/erdos-szekeres-pairs.elf) ·
[Collision exclusion](../math/erdos-szekeres-collisions.elf) ·
[Theorem](../math/erdos-szekeres.elf)

`erdos-szekeres-values.elf` specializes the construction to distinct
natural values. `es-distinct-solve` returns the concrete subsequence,
its original positions in chronological order, and strict comparisons
between successive selected values. `es-certify-input` also computes a
comparison table from closed natural values or gives two distinct
positions of a repeated value. The examples check the actual witnesses
[1, 3, 4] and [4, 3, 1] in two five-entry inputs and exercise the repeated
value case.
[Subsequence values](../math/erdos-szekeres-values.elf) ·
[Input certificates and examples](../math/erdos-szekeres-input.elf)

## Sequences with ties

For any closed list of natural values with more than A·B entries,
`et-strict-up-solve` constructs a strictly increasing subsequence
of length A+1 or a nonincreasing one of length B+1.
`et-strict-down-solve` constructs a nondecreasing subsequence of
length A+1 or a strictly decreasing one of length B+1.

`et-order-build` computes the triangular comparison table using
natural trichotomy and assigns ties to the chosen weak direction.
The original rank-pair solver works unchanged on that table.
`et-path-values` returns both the finite index list and the actual
selected value list. `et-selected-lookup` relates each selected
value to its original position. `et-selected-pair` gives a
strictly increasing pair of original positions and the designated
value comparison for any two ordered positions in the output.

Two examples check the weak directions on an all-equal sequence.
The strict examples check the actual triples [0, 1, 2] and
[2, 1, 0], both at original positions [0, 2, 3] of inputs
containing repeated ones.
[Comparison tables with ties](../math/erdos-szekeres-tie-order.elf) ·
[Position and value witnesses](../math/erdos-szekeres-tie-subsequence.elf) ·
[Both tied variants](../math/erdos-szekeres-ties.elf)
