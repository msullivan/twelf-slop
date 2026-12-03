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
