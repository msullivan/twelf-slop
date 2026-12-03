# Bounded monotone fixed-point iteration

`templates/finite-iteration.gelf` takes a preorder, a total monotone
step relation, and a rank below a fixed numerical height. For an
increasing step, equal ranks must imply equivalence in the preorder.
No enumeration of the carrier is needed.

From an ascending initial step, `iteration-…-remaining` computes a
fixed point and an explicit trace, with at most height minus initial
rank strict advances. The trace counts advances, so finding the fixed
point also requires the final comparison. Fixedness means the final
element and its next value are mutually below each other. The result
is above the start and below every pre-fixed element above the start,
where pre-fixed means its image is below it. Any two completed
iterations from the same start therefore give equivalent results.

`math/finite-iteration-arith.elf` checks the rank and fuel invariants.
`math/finite-iteration-chain.elf` defines a three-element chain and
its truncated successor. `instances/finite-iteration.elf.in`
instantiates the template and checks that bottom reaches top in two
advances and the middle reaches it in one remaining advance.

Generate `build/finite-iteration.elf` with
`make build/finite-iteration.elf`. After `math/graph-finite.elf`,
load `math/finite-iteration-arith.elf`,
`math/finite-iteration-chain.elf`, then the generated signature.
