# Minimal DFAs for finite general CFG languages

`computability/cfg-general-finite-min-dfa.elf` composes the exact finite CFG reconstruction with the complete binary DFA minimizer. `gfm-compile` accepts a CFG finiteness certificate. `gfm-compile-trie` accepts an exact trie of the accepted words. Each returns the DFA, the exact strict length cutoff, and the exact number of states. `gfm-language-forward` turns an original grammar derivation into DFA acceptance. `gfm-language-back` recovers an original grammar derivation from acceptance.

`gfm-minimal` proves a numerical lower bound for every competing complete binary DFA with the same language. Its agreement certificate contains the two constructive transports between the competitor and original grammar. The proof decides equivalence with the initial trie DFA, uses the transports to contradict any distinguishing word, and applies the verified quotient state bound.

`gfm-accessible` gives an access word for each minimized state. `gfm-distinguishable` gives a distinguishing suffix for every pair of distinct states. Together these certificates expose the reachable residual classes represented by the minimized table.

The executable query in `cfg-general-finite-min-dfa-examples.elf` minimizes the trie for the language containing only epsilon and checks that the resulting two-state machine accepts epsilon and rejects both one-letter words. The companion theorem transports an actual epsilon derivation from the original fixture and back, given the fixture's exact trie.
