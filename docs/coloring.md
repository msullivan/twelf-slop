# Finite graph three-coloring via CNF

A graph is an edge list whose endpoints are bounded vertex indices.
A coloring gives one of red, green, and blue to every vertex.
A proper-coloring derivation supplies color lookups and evidence
that the endpoints differ for every edge occurrence. Repeated edges
and self-loops are preserved by the compiler.

The compiler represents each vertex by three consecutive Boolean
variables, one per color. A positive clause requires at least one
true bit. Three negative binary clauses exclude pairs of true bits.
For each edge occurrence another three binary clauses exclude
matching colors at its endpoints.

- [Bounded graphs and assignments](../logic/sat-color.elf) define the
  three-variable layout and show that the lookup of a packed bit
  agrees with lookup of its original vertex color.
- [Vertex constraints](../logic/sat-color-vertices.elf) prove both
  directions of the exactly-one constraint.
- [Compilation](../logic/sat-color-compile.elf) constructs the
  variable layout, vertex clauses, and edge clauses for every graph.
- [Correctness](../logic/sat-color-correct.elf) checks that
  `sc-forward` packs any proper coloring into a model of its CNF.
  `sc-reflect` recovers a proper coloring whose packed assignment
  is exactly the given model.

Load the four signatures in the order above after
`math/nat.elf`, `logic/sat.elf`, `logic/sat-verifier.elf`, and
`logic/sat-circuit-clauses.elf`.
