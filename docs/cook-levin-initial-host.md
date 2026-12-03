# Cook–Levin initial writer on the transition host

The initial writer operates on lanes 0–4 of the fourteen-bank
transition controller. Its nine added banks preserve the independently
prepared stride, offset, remaining row count, and cell count. The
packet stream is terminated by an empty stack. Its exact row run
therefore leaves the lower countdown in lane 1 and an empty lane 4.

The cleanup drains lane 1 to its blank and initializes the blank
width counter in lane 4. The independently initialized copy of
the transition offset in lane 10 is preserved. For lower
countdown K, cleanup uses exactly 5K+6 multitape ticks and adds
seven units of the common row meter. The resulting host has its
full transition-entry scratch layout.

`ce-initial-program-build` compiles the same program for every
qualifying runtime store. `ce-initial-exact` produces the exact
packed shifted initial block in front of the supplied suffix,
the transition-entry run, and its tick bound. Load
`cook-levin-emit-initial-host.elf` and
`cook-levin-emit-initial-cleanup.elf` after the open-row meter,
the native padding lemmas, and the motion run.
[Host placement](../computability/cook-levin-emit-initial-host.elf) ·
[Cleanup and initialization](../computability/cook-levin-emit-initial-cleanup.elf)

The full writer carries a separate unary arity in lane 14, after
the fourteen-bank controller. `ce-initial-protect-meter` lifts a
controller run and preserves both the arity and its exact costs.
`ce-initial-header-run` inserts the nine non-header controller
banks between the five common banks and the arity. It writes the
canonical header at exact cost 5M+6 and drains only the arity
counter. The four-bank packed-header helper remains distinct from
the measured six-bank writer.
[Protected arity and header](../computability/cook-levin-emit-initial-header.elf)

`ce-initial-pipeline-build` compiles three fixed fourteen-bank
stages and the header as one fifteen-bank program.
`ce-initial-pipeline-run` takes their meeting metered executions,
keeps the arity protected across the first three runs, and appends
the header stage. The returned meter records the sum of the supplied
stage coefficients plus nine units for header and sequencing.
The example checks the exact packed bits after three short stages.
[Four-stage execution](../computability/cook-levin-emit-initial-pipeline.elf)
