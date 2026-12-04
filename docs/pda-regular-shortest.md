# Shortest counterexamples to a regular upper bound on a nondeterministic PDA

`pnr-decide` takes a native finite binary pushdown machine and a complete binary DFA. It decides whether every word accepted by the pushdown machine is accepted by the DFA. The pushdown machine can branch nondeterministically and take silent transitions.

The compiler converts the pushdown language to CNF and intersects it with the complemented DFA. The exact correspondence sends any original accepting pushdown run and rejecting DFA evaluation to a difference-grammar derivation. Conversely, any such derivation yields a run of the original pushdown machine and a rejection by the original DFA on the same word.

The positive result proves containment and turns any supplied native accepting run into DFA acceptance. The negative result returns a shortest counterexample with its exact length, original accepting pushdown run, and rejecting DFA evaluation. `pnr-shortest-refute` rules out strictly shorter counterexamples. This is a directional upper-bound test.

The executable epsilon example uses a quiet accepting branch from the nondeterministic fixture. A second checked example transports those runs through the compiled difference grammar, given its compiler certificate.
