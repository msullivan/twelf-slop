# Emptiness and shortest witnesses for complete real-time DPDAs

`re-emptiness-decide` decides whether a complete real-time end-marked DPDA accepts any binary word. It compiles the machine to the native PDA, converts that PDA into a general CFG, normalizes the CFG to CNF, and applies checked CFG emptiness. The accepted branch returns an actual source evaluation at the exact binary word. In the empty branch, `re-empty-refute` transports any purported accepting source run to the empty CNF grammar and derives a contradiction.

`re-shortest-decide` additionally certifies the minimum accepted length. It starts from the finite accepted word supplied by the productivity check. The CNF search tests inclusion in the DFA language of words at least as long as the current bound. A positive answer certifies the current witness as shortest. A negative answer gives a strictly shorter accepted word and permits search at the preceding bound. `csm-minimal-refute` and `re-minimal-refute` refute every purported shorter witness. The certificate concerns length, so several different words may share the minimum.

## Regular inclusion in both directions

- `re-inclusion-decide` decides whether the DPDA language is contained in a DFA language by testing the DPDA's regular difference. `re-shortest-inclusion-decide` returns a minimum-length directional counterexample when inclusion fails.
- `rr-inclusion-decide` decides whether the DFA language is contained in the DPDA language. It intersects the DFA with the checked complement of the DPDA, then decides emptiness with a shortest witness. Its negative result includes the DFA acceptance and the original DPDA's rejection.

Positive inclusion certificates compute acceptance on the receiving side from any actual member on the sending side. Negative certificates with minimum length refute every strictly shorter directional counterexample.

## Files in load order

- `cfg-shortest.elf` loads after `cfg-dfa-inclusion.elf` and `automata-length-threshold.elf`. It gives the reusable CNF minimum-length decision.
- `pda-realtime-emptiness.elf` loads after the PDA-to-CFG and real-time native embeddings and the CFG emptiness proof.
- `pda-realtime-inclusion.elf` uses the real-time product's regular-difference equivalence.
- `pda-realtime-shortest.elf` lifts the CNF minimum-length certificates to real-time DPDAs and their regular difference.
- `pda-realtime-regular-contained.elf` proves the reverse-direction regular inclusion decision.
- `cfg-shortest-examples.elf` checks descent from the accepted word `0` to the shortest empty word.
- `pda-realtime-emptiness-examples.elf` checks reflection of an empty-word counterexample from each compiled difference. The full DPDA-to-CNF searches are covered by their universal totality proofs.
