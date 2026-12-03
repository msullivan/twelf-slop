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
acceptance by a native halt. The composed output-size bound and the
SAT verifier clock concern different computations. The concrete
running time of the source-to-SAT compiler is a separate theorem.
