# Shortest accepted words of nondeterministic PDAs

`computability/pda-shortest.elf` finds a shortest accepted word in the existing finite native PDA model. The model admits nondeterministic transitions, silent transitions, and reads of either binary symbol. Acceptance uses the machine's specified initial stack policy and designated final control with empty stack.

`pns-decide` compiles the PDA to a general CFG and then to binary CNF. The checked CNF shortest-word decision returns either emptiness or a word, its exact length, and a minimum certificate. The two grammar compiler correctness theorems recover an actual source accepting run for the returned word. `pns-minimal-refute` transports any purported shorter accepting run into a shorter CNF derivation and derives a contradiction. `pns-empty-refute` similarly contradicts any purported accepting run for an empty language.

The examples check native run transport for the one-letter machine given a compiler certificate. A concrete query uses the quiet branch of the two-control nondeterministic fixture to certify epsilon directly as a shortest accepted word. The full CNF pipeline is checked for totality. The one-letter end-to-end query reached the interpreter timeout and is omitted from the checked examples.
