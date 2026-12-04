# Exact cutoff and ambiguity for finite general CFG languages

`gqf-finite-decide` takes a checked general CFG finiteness certificate.
It computes the least strict length cutoff and decides ambiguity among
the original derivations on the entire language.

`gqf-cutoff-build` constructs the exact finite accepted-word trie using
the supplied finiteness bound. The trie traversal gives cutoff zero for
an empty language. Otherwise it gives one plus the longest accepted
length, and `gqf-cutoff-last` returns a word at that length with its
original membership proof. `gqf-cutoff-bound` proves every accepted
word is shorter than the cutoff. `gqf-cutoff-minimal` compares it
against any other checked finiteness cutoff. The input bound determines
the size of the initial trie construction.

`gqf-finite-decide-exact` uses the
[bounded original ambiguity decision](cfg-general-occurrence-ambiguity.md)
at the tight cutoff. A positive result contains a shortest ambiguous
word and two distinct original LF derivations. A negative result
proves equality of any two original start derivations of the same
yield, through `gqf-global-eq`. Finiteness supplies the length bound.
All derivation comparisons use the original general grammar, including
different epsilon seed slots and proofs grown through productive cycles.

Load the following files in order after the finite-language trie,
general CFG finiteness, exact general CFG bounded ambiguity, and
the maximum and order lemmas they use.

1. [automata-finite-trie-cutoff.elf](../computability/automata-finite-trie-cutoff.elf)
2. [cfg-general-finite-cutoff.elf](../computability/cfg-general-finite-cutoff.elf)
3. [cfg-general-finite-ambiguity.elf](../computability/cfg-general-finite-ambiguity.elf)
4. [cfg-general-finite-ambiguity-examples.elf](../computability/cfg-general-finite-ambiguity-examples.elf),
   after `cfg-original-count-examples.elf`.

The closed trie examples show an empty rejecting trie with cutoff zero
and a trie accepting `ε` and `0` with cutoff two, despite a longer
rejecting branch. A checked specialization for the duplicate epsilon
grammar takes a finiteness certificate, proves its tight cutoff is one,
and extracts a shortest original ambiguity. Twelf checks this example
for totality over the supplied finiteness certificate. Executing the
full finiteness construction as a query used excessive memory.
