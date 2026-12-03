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

## Size and decision certificates

The [size theorem](../logic/sat-color-size.elf) constructs arithmetic
derivations for exactly `3V` variables and `4V + 3E` clauses, where
`V` is the vertex count and `E` counts edge occurrences in the
list. It also certifies that every clause has at most three literals.
The variable and clause counts use the bounded-index syntax. The
theorem leaves the bit representation and compiler runtime separate.

The [decision procedure](../logic/sat-color-decision.elf) compiles the
graph, calls the checked exhaustive SAT solver, then returns either a
proper coloring or its compiled formula with a SAT refutation.
`sc-no-color` turns a purported proper coloring of a refuted graph
into a contradiction. Queries verify rejection of a self-loop, a
coloring of two vertices with a repeated edge, and the empty graph.

Load `logic/sat-color-size.elf` and `logic/sat-color-decision.elf`
after correctness, with the SAT search and clause-width signatures
already loaded.
