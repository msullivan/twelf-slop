# Acceptance cost at the raw input length

Load `computability/cook-levin-emit-accept-length.elf` after
`cook-levin-emit-accept-polynomial.elf`,
`cook-levin-emit-controller-cost.elf`, and
`cook-levin-verifier-geometry.elf`.

`ce-accept-policy-budget-build` fixes a natural-coefficient polynomial
from the compiled acceptance host and the verifier's certificate and
time policies. Its construction substitutes the canonical row-width
polynomial (J(L)) into the acceptance bound
((J(L)+1)(A J(L)+S+19K+32)). Here (L) is the raw input length,
(A) and (S) are computed from the fixed host code, and (K) is the
fixed number of control columns.

`ce-accept-policy-run` evaluates this fixed polynomial using the
certified geometry arithmetic and bounds the actual weighted
structured ticks of the host run. `ce-accept-policy-layout-run`
obtains the needed arithmetic from the canonical verifier layout
and checks that its input length agrees with the length used to
evaluate the policies. Both return `ce-controller-cap` together with
the polynomial evaluation so the acceptance price can be combined
with other structured controller stages.

Load `cook-levin-emit-controller-place-cost.elf` after the controller
cost, structured lane placement, and acceptance loop cost signatures.
Its generic `ce-controller-cap-place` preserves both exact counts and
the cap under an ordered placement with arbitrary inert banks.
`ce-controller-cap-place-known` transports the same cap to an
already-constructed lifted run from the same placed input store.
