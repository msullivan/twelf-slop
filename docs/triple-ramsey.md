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
