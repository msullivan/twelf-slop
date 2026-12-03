# Finite Ramsey for triples

A triple coloring is a triangular table whose row at vertex (i)
is an indexed pair coloring of the vertices after (i). Reading
an edge of this pair table gives the color of a triple headed by
(i). `ht-edge-read` returns the color and its proof for any
three original vertices in chronological order.

`ht-over-build` restricts a triple coloring to an ordered list of
ambient vertex indices. `ht-over-edge` transports any triple from
the restricted table back to those original indices with exactly
the same color.
[Indexed triple coloring](../math/triple-ramsey-coloring.elf) ·
[Ordered restrictions](../math/triple-ramsey-restriction.elf)

`math/triple-ramsey-stable.elf` represents selections for which the color of
each triple depends only on its first vertex. Its pair table repeats each
vertex's tag across that vertex's row. The checked tag lookup recovers the
original triple, and stability is preserved when lifting a restricted coloring.

`math/triple-ramsey-stage.elf` computes a sufficient size `S(m)` for a stable
selection of length `m`. It uses `S(0) = 0` and
`S(m+1) = 1 + P(S(m))`, with `P` the finite-color pair Ramsey bound.
The first vertex's link coloring has a uniform subset of length `S(m)`.
Recursion inside that subset supplies the later vertices and their tags.
The stability theorem returns the selected vertices in the original coloring.

`ht-bound-build` computes `S(P(r))` for any positive number of colors and
any target cardinality `r`. Given a table with at least that many vertices,
`ht-solve` applies the pair solver to the tags and returns the chosen color
and `r` strictly increasing original vertex indices. For any three increasing
positions in the returned subset, `ht-homogeneous-triple` gives evidence
that their original triple has the chosen color. The bound is sufficient and
can grow rapidly. For targets below three the triple condition is vacuous.
[Constructive theorem and checked triangle example](../math/triple-ramsey.elf)
