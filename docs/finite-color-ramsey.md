# Constructive finite Ramsey for indexed colors

The coloring is a triangular table on (N) vertices, with one
finite index from (C) colors for each unordered pair. The theorem
uses (Cgeq 1). Its homogeneous subset is an explicit list of
original vertex indices, together with a color index and edge
evidence for every pair.

The proof separates color zero from the other colors and applies
the checked two-color solver. A subset in color zero already
provides the result. A subset in the second class gives a residual
coloring with one fewer color. An induced edge of color (j) in
that table corresponds to an edge of color (j+1) between its
original vertices. This correspondence lifts the recursive witness
back to the full coloring.
[Indexed colorings and collapse](../math/finite-color-ramsey-coloring.elf) ·
[Residual colorings and ambient lift](../math/finite-color-ramsey-residual.elf)
