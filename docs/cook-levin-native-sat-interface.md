# Cook–Levin and the native SAT verifier

`computability/cook-levin-native-sat-interface.elf` composes the
polynomial-policy Cook–Levin compiler with the fixed native two-tape
SAT verifier. It loads after the Cook–Levin geometry bounds and the
native packed SAT clock.

`cl-native-sat-build` returns a standalone packed SAT word, a
certified compilation, and the polynomial bound on its length.
`cl-native-sat-forward` turns a source verifier acceptance into a
short binary certificate for that word and a fuel-bounded run of
the fixed SAT table. The SAT certificate fits the packed word length
and the fuel is four times that length plus two native ticks.

`cl-native-sat-back` turns native SAT acceptance under this deadline
back into source acceptance. `cl-native-sat-check-back` likewise
recovers source acceptance when the executable checker accepts the
compiled word on any raw binary guess.

The source interface uses the exact certificate length and moving
tick bound given by its two polynomial policies. It represents
acceptance by a native halt. The source-to-SAT execution bound and the SAT verifier clock concern
different computations. The
[fixed native reduction](cook-levin.md#the-fixed-native-reduction)
certifies the former on literal inputs.

## Verifiers with a distinct accepting state

`computability/cook-levin-verifier-exits.elf` converts a native
verifier with a designated accepting address to the halting interface.
The compiler preserves ordinary moves and stops at the accepting
address. All other stop cells, including implicit stops in the
covered state range, jump to a fresh state whose only transitions
keep moving right. The selected range includes the entry state and
every ordinary move target.

`cl-exit-forward-run` and `cl-exit-back-run` preserve the final tape
and the exact number of moving ticks in both directions. The source
run must end in a stopping tick at the designated accepting address.
The sink divergence proof rules out an accepting halt after a
rejecting stop.

`computability/cook-levin-verifier-exit-interface.elf` composes this
conversion with the two polynomial policies, the Cook–Levin
compiler, and the native SAT verifier. `cl-exit-sat-build` constructs
the packed word and its output-size budget. `cl-exit-sat-forward`
and `cl-exit-sat-back` translate between source accepting-exit
witnesses and short guesses accepted by the native SAT table within
its deadline. Checked examples run the converted machine through
an accepting exit and a rejecting exit.
