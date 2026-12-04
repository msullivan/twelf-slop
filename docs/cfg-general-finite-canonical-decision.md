# Finite CFG comparison via minimized DFA products

`computability/cfg-general-finite-canonical-decision.elf` compares arbitrary finite binary CFG languages by running the checked product search on the minimized DFAs underlying their canonical tables. It can take finiteness certificates with `gcd-decide`, exact tries with `gcd-decide-tries`, or previously compiled canonical tables with `gcd-compare`.

The equality branch proves equality of the canonical tables. The canonical DFA development turns that equality into original language equivalence and transports original grammar derivations in both directions. The comparison uses the minimized product to establish equality without another symmetric-difference trie construction.

The difference branch returns a shortest separating word, its length, an actual derivation in one original grammar, and an exact rejection witness in the other. The proof transports arbitrary original disagreements back into DFA disagreements, so `gcd-shortest-no-shorter` excludes all strictly shorter original disagreements. `gcd-shortest-table-conflict` refutes equality of the canonical tables using the returned grammar discrepancy.
