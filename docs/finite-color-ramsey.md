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

Let (U_2(a,b)) be the sufficient bound computed by the two-color
recurrence. `fc-bound-build` computes (B_1(r)=r) and
(B_{c+1}(r)=U_2(r,B_c(r))). Given a closed table and evidence that
its size meets the bound, `fc-solve` returns a homogeneous subset
of exactly (r) vertices. It also returns the actual color.
`fc-clique-pair` recovers the edge evidence for any two selected
positions, and `fc-edge-chronological` shows their ambient
endpoints are distinct and ordered.

An executable example computes the sufficient size (B_3(3)=21).
It colors edge 0–1 in color zero and every other pair in color two.
The solver recurses through both color reductions and recovers
vertices 0, 2, and 3 in the original color two.

Load `finite-color-ramsey-coloring.elf`,
`finite-color-ramsey-residual.elf`, `finite-color-ramsey-base.elf`,
and `finite-color-ramsey.elf` in that order after the two-color
Ramsey development.
[One-color case](../math/finite-color-ramsey-base.elf) ·
[Recursive bound and solver](../math/finite-color-ramsey.elf)
