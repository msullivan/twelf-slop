# Finite Ramsey theorem for two colors on pairs

A triangular table supplies one color for each unordered pair of
distinct vertices. We use the table type shared by the Erdős–Szekeres
development. The two direction constructors serve as color names.
No transitivity assumption is required.

`ra-induced-build` restricts a coloring to a bit mask, and
`ra-edge-lift` proves its edges retain their ambient colors.
A homogeneous subset is an explicit list of finite vertex indices
with a same-color edge between each earlier and later position.
`ra-clique-pair` reads that edge from two list lookups.
`ra-clique-lift` transports this witness out of an induced subset.
[Induced colorings](../math/finite-ramsey-subsets.elf) ·
[Homogeneous subsets](../math/finite-ramsey-homogeneous.elf)
