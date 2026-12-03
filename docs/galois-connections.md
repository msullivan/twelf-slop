# Galois connections and closure

`templates/galois-connection.gelf` takes two preorders and graphs of
an adjoint pair. The supplied proofs translate lower and upper bounds
in both directions. The template checks the unit, counit, monotonicity
of each adjoint, and the resulting closure and kernel operators.
Idempotence provides order witnesses in both directions, so these
results apply to preorders as well as partial orders. The closure is
least among closed elements above the input. The kernel is greatest
among its fixed elements below the input.

`math/galois-nat.elf` checks an adjunction on the natural numbers.
Doubling (a) is below (b) exactly when (a) is below
(lfloor b/2floor). `instances/galois.elf.in` instantiates the
template with these maps. It proves that the closure is the identity
and that the kernel is even truncation, including the greatest-even
property. The example query checks that five truncates to four.

Generate `build/galois.elf` with `make build/galois.elf`. Load
`math/galois-nat.elf` after `math/nat.elf`, and load the generated
signature once the order lemmas in `math/graph-finite.elf` are available.

The left adjoint's image is kernel-fixed up to order, and the right
adjoint's image is closure-fixed up to order. Each adjoint reflects
order on the corresponding fixed points. Any choice of round trip
on a fixed point returns an order-equivalent element. Together these
theorems describe the order correspondence between the closed lower
and kernel-fixed upper elements.

`templates/galois-bounds.gelf` adds binary bound preservation for
adjunctions with supplied joins and meets. The left adjoint preserves
joins and the right adjoint preserves meets, each up to preorder
equivalence. Load `math/galois-nat-bounds.elf` before the generated
instance for the exact natural-number equations proved by
`gc-double-max` and `gc-half-min`.
