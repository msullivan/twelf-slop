# Transition writer controller costs

[The generic controller lemmas](../computability/cook-levin-emit-controller-cost.elf)
produce an exact structured execution cost from bounded packet runs.
A while loop with (n) enabled iterations at packet cap (L) takes
at most (n(L+2)+2) multitape ticks. A fixed sequence of (n) packets
with a no-op base takes at most (n(L+1)+1) ticks. Both charge the
structured compiler's actual guards and sequencing.

[The head scan](../computability/cook-levin-emit-head-cost.elf)
uses the exact runs in the candidate schedule and its unary countdown.
Its fixed counter edits take eleven ticks and sequencing the packet
adds one. Thus a scan of (n) candidate heads with packet cap (L)
takes at most (n(L+14)+2) ticks, including all tests.
[The two-boundary scan](../computability/cook-levin-emit-edge-cost.elf)
adds thirty ticks to the sum of its high, interior, and low run caps.
[The control-state schedule](../computability/cook-levin-emit-state-cost.elf)
instantiates the fixed sequence lemma with the actual state packet
runs and preserves the endpoints of the guarded formula schedule.

These results accept local packet cost certificates as inputs. The
controller bounds can be composed with polynomial costs for tape
width, unary indices, and guarded clause generation as those
certificates are constructed.

[The outer row loop](../computability/cook-levin-emit-runtime-row-cost.elf)
uses the exact reducer and writer runs in its plan. For (T) rows it
costs at most (T(R+E+7)+2) multitape ticks, where (R) bounds
one offset reduction and (E) bounds one row emission. This includes
the row countdown pop, both sequencing jumps, and all guard tests.
