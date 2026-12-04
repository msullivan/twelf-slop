# Runtime motion setup and the transition polynomial

[The motion meter primitives](../computability/cook-levin-emit-motion-meter-core.elf)
bound a nondestructive unary copy by (10(M+1)) multitape ticks,
a triple copy by (32(M+1)), and a clearing pass by (5(M+1)).
Here (M) is any supplied ceiling for the source counters.
[The setup proofs](../computability/cook-levin-emit-motion-meter-setup.elf)
bound both endpoint calculations together by (43(M+1)) and the
halted-action full-width calculation by (49(M+1)).
[The ready-action calculation](../computability/cook-levin-emit-motion-meter-ready.elf)
bounds packing both copy widths by (119(M+1)). It uses the
actual runtime cell count and candidate countdown, preserves the
persistent geometry, and restores the temporary index banks.

[The controller polynomial](../computability/cook-levin-emit-controller-polynomial.elf)
evaluates the row controller's envelope (T(R+E+7)+2) at one raw
input length. It takes the given fixed polynomials for the time,
offset reduction, and one row emission, along with the corresponding
priced row plan, and bounds the actual run. Its reducer polynomial
is (15J+8), evaluated from the row stride polynomial (J).

[Ready and halted tape actions](../computability/cook-levin-emit-motion-tape-priced.elf)
now return the exact guarded packed formula and a cost witness for
the executable geometry controller. [Control actions](../computability/cook-levin-emit-control-priced.elf)
use the same arity and stride polynomials. [The motion polynomial](../computability/cook-levin-emit-motion-polynomial.elf)
prices each guarded copy slice against the common stride (J)
and guarded equality cap (B). A ready window uses two copy bounds
(J(B+6)+2), one local-mask bound (J(B+9)+3),
one displacement bound (4J+1), and seven fixed ticks. A halted
window uses just the single copy bound. The bounds include endpoint
setup, width setup where needed, and both clearing passes.

[The compiled head packet](../computability/cook-levin-emit-fixed-head-priced.elf)
prices all three possible symbol cases at one common polynomial. The
static four-literal guard budget is independent of the guard sign
pattern. Its [prelude and cleanup](../computability/cook-levin-emit-head-meter.elf)
charge (81(M+1)) and (29(M+1)), respectively, for copying, loading,
and releasing the live guards. [The exact interior scan](../computability/cook-levin-emit-interior-priced.elf)
fits (C(H+14)+2), using the evaluated cell count (C) and head
packet cap (H) at raw input length.

[The transition geometry bounds](../computability/cook-levin-emit-transition-price-geometry.elf)
place the old row endpoint ((k+2)J) below the complete tableau arity
((T+1)J) for the transition out of row (k). Its guarded equality
cap is static in the verifier's four guard literals and affine in the
arity. [The pointwise expression order](../computability/cook-levin-emit-price-monotone.elf)
compares the constituent polynomials while keeping the exact run.
Thus a row can use its own intrinsic formula scope for correctness
and the shared global arity polynomial for a uniform runtime cap.

[The complete state sequence](../computability/cook-levin-emit-transition-slice-priced.elf)
charges each state at the common state cap (S) and derives the
fixed per-row bound (E=K(S+1)+1), where (K) is the verifier
control width. [The shifted row price](../computability/cook-levin-emit-global-row-priced.elf)
transports this cap to global arity using pointwise monotonicity.
[The full loop](../computability/cook-levin-emit-transition-rows-priced.elf)
constructs the standard ordered packed transition rows and prices the
actual fourteen-bank execution at (T((15J+8)+E+7)+2).
All runtime inputs to this polynomial are evaluated at the same raw
input length. The static plan supplies only fixed verifier and guard
coefficients, so the bound is uniform over words of that length.
