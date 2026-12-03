# The DFA pumping lemma

`dp-pumping` takes a binary DFA with (N) states, an accepting
derivation for a word (w), and a proof that (|w| \geq N). It
constructs words (x,y,z) and a certificate that

- (w = xyz)
- (|y| > 0)
- (|xy| \leq N)
- the state after reading (x) returns to itself after reading (y)
  and reaches an accepting state after reading (z)

`dp-pump-accept` takes that certificate and any natural number (k).
It computes (xy^kz), gives its exact word decomposition, and proves
that the original DFA accepts it. The theorem includes (k=0).

The proof records the states reached at the first (N+1) prefix
positions, from the empty prefix through the first (N) symbols.
The constructive pigeonhole theorem finds a pair of strictly ordered
positions that encode the same state. Their difference supplies the
positive loop. The proof then builds a path around that loop (k)
times and concatenates the original prefix and suffix paths.

## Nonregularity of equal zero and one blocks

`dp-blocks-nonregular` refutes any proposed binary DFA recognizer for
the language ({0^n1^n : n \geq 0}). A recognizer supplies both
directions between the block-language membership judgment and DFA
acceptance. The proof feeds an (N)-state recognizer the word
(0^N1^N). Since the pumping loop ends in the first (N) symbols,
it consists entirely of zeros. Pumping down leaves the number of ones
unchanged and strictly decreases the number of zeros. The resulting
accepted word therefore cannot belong to the proposed language.

## Verification and load order

Load the finite pigeonhole theorem and the
[DFA minimization development](automata-min.md) through
`computability/automata-min-bound.elf`. The pumping proof reuses the
conversion between DFA states and the bounded indices of finite maps.

1. [Prefix traces and cuts](../computability/automata-pumping-prefix.elf)
2. [Repeated states and factorization](../computability/automata-pumping-factor.elf)
3. [Pumping and repetition](../computability/automata-pumping.elf)
4. [Symbol counts and zero prefixes](../computability/automata-pumping-counts.elf)
5. [Nonregularity of equal blocks](../computability/automata-pumping-nonregular.elf)
6. [Executable example](../computability/automata-pumping-examples.elf)

Twelf checks the universal statements with `%total` in the empty LF
context. The executable query factors `10` as the empty prefix,
loop `1), and suffix `0` in the one-state accepting DFA, then checks
acceptance of `0` and `110` after pumping zero and two copies.
