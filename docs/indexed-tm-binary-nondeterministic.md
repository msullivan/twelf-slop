# Indexed binary nondeterministic machines

Two indexed binary single-tape machines can share one finite control
space. Their selected branch reads the same tape and uses the same
control state. The choice bit selects one transition table for that
tick, and the action of that table either stops or chooses the next
shared state. [Indexed branches](../computability/indexed-tm-binary-nondeterministic.elf)

`ibn-embed-build` takes two raw binary transition tables with lengths
`L` and `R`. The compiler uses `N = max(L,R)`, fills missing rows
of either branch with stops, and introduces one shared stop state.
Both compiled tables have `N + 1` rows.

Within the common length, raw address `q` maps to finite address
`q + 1`. The address theorems read back the exact ordinal and
its strict bound, and construct the indexed address given that
bound. Addresses at or beyond `N` map to the shared stop at finite
address zero, with proofs of both directions of that condition.
A move to a row present only in the other branch keeps that row's
address. On the next tick, the choice bit determines whether that
row is available or stops.

| Closed-world total judgment | Result |
| --- | --- |
| `ibn-select-forward` | A raw tick lifts to an indexed tick with the same literal choice bit and the corresponding outcome. |
| `ibn-select-reflect` | An indexed tick reflects to a raw tick with the same choice, and its outcome has the shared address mapping. |
| `ibn-halts-forward` | A raw halt from a related input lifts with the same literal branch word and moving tick count. |
| `ibn-halts-reflect` | An indexed halt reflects from the given raw input, with the same literal branch word and moving tick count. |

Every related pair of configurations has the same explicit tape.
The branch word includes the final stopping choice. The checked
example jumps from the shorter zero table to a row present only in
the one table, selects one to write and return, then selects one
again to halt. Reflection recovers its exact raw final tape and state.

Load `computability/indexed-tm-binary-nondeterministic.elf` immediately
after `computability/binary-alphabet-nondeterministic.elf` with the
earlier `nat-max`, ternary determinism, and legacy indexed binary-run
signatures available.
