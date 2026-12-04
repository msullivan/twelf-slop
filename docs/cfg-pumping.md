# The context-free pumping lemma

For a binary CNF grammar with `n` nonterminals, a word of length
at least `2^n + 1` in its language can be written as `uvxyz`
with these properties.

- At least one of `v` or `y` is nonempty.
- The length of `vxy` is at most `2^n`.
- For every natural number `k`, `uv^kxy^kz` has a parse in the
  original grammar.

`cb-pumping-lemma` computes all five factors and delivers a certificate
of the original decomposition, the length bound, and a nonempty pump.
`cb-pumping-accept` takes that certificate and a repetition count,
returns the exact pumped word with its two power witnesses, and
constructs a parse. The chosen center word `x` is also nonempty.

The proof chooses a subtree of height `n` on a longest branch.
This subtree has at most `2^n` terminal leaves. Its branch contains
`n + 1` nonterminal occurrences, and the finite pigeonhole theorem
finds a repeated nonterminal. The segment between its two occurrences
forms a one-hole context. Every descent follows a binary production,
so at least one nonempty sibling yield contributes to the context's
prefix or suffix. Repeating the context gives the two word powers in
lockstep.

The signature files are loaded in this order.

1. `cfg-pump-context.elf` and `cfg-pump-height.elf` define contexts,
   fill operations, and exact parse heights.
2. `cfg-pump-trace.elf`, `cfg-pump-cycle.elf`, and `cfg-pump-parse.elf`
   prove the repeated context theorem for tall parses.
3. `cfg-pump-word-frame.elf`, `cfg-pump-length.elf`, and
   `cfg-pump-word-repeat.elf` recover the surrounding words, bound
   yield length, and identify repeated fillings with word powers.
4. `cfg-pumping-lemma.elf` proves the whole-language result.
   `cfg-pumping-examples.elf` checks a parse of `000` whose pumped
   outputs for counts zero and two are `00` and `0000`.

Load this sequence after `cfg-emptiness.elf`, `cfg-chart-count-spans.elf`,
`automata-pumping-counts.elf`, `regex-homomorphism-correct.elf`,
and `math/finite-iteration-arith.elf`.
