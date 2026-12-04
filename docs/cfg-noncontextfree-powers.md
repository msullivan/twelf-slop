# Zero words of power-of-two length are not context-free

The language contains exactly the words `0^(2^k)` for natural numbers
`k`. `nb-power-distinguish` takes any binary CNF grammar and produces a
specific word where the grammar and this language disagree.
`nb-full-power-distinguish` gives the same result for the general
finite binary grammar presentation by using checked CNF normalization.

For a CNF grammar with `n` nonterminals, the procedure tests the
all-zero word of length `2^(n+1)`. A rejected word is already a
counterexample. If the grammar accepts it, applying the pumping lemma
at repetition count zero gives another accepted word. The two removed
fragments together have positive length strictly less than `2^n`.
The strict upper bound holds because the middle fragment of the
decomposition contains at least one letter and the whole middle block
has length at most `2^n`. The new length therefore lies strictly
between the consecutive powers `2^n` and `2^(n+1)`.

Load the following files after `cfg-pumping-lemma.elf`.

1. `cfg-power-gap.elf` proves the gap and removal inequalities.
2. `cfg-pump-removal-length.elf` proves the exact removal equation and
   bounds the number of removed letters.
3. `cfg-noncontextfree-powers.elf` constructs the CNF disagreement.
4. `cfg-general-noncontextfree-powers.elf` lifts that result to general
   grammars. It also requires `cfg-general-language.elf`.

Load `cfg-noncontextfree-powers-examples.elf` after
`cfg-pumping-examples.elf`. The closed checks show that an empty
grammar misses `0000` and that the grammar for all nonempty zero words
contains the misplaced word `000`.
