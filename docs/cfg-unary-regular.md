# Unary context-free languages are regular

For a finite binary CFG and a selected symbol, the compiler constructs
a DFA for exactly the source words consisting entirely of that symbol.
This proves regularity of unary context-free languages. The empty word
is included exactly when the source grammar accepts it.

For a CNF grammar with `n` nonterminals, the compiler uses the bound
`B = 2^n` and the common period `B!`. The pumping lemma adds some
positive increment at most `B` to any accepted monochrome word of
length greater than `B`. The factorial is a multiple of every such
increment, so taking sufficiently many repetitions adds the same period
to every long accepted monochrome word.

The compiler scans the `B!` residue progressions starting at the
lengths `B + 1` through `B + B!`. For each one it uses CFG–DFA
intersection and grammar emptiness to find an accepted witness or
certify that the residue contains no accepted word. An inhabited
residue contributes the entire progression starting at its witness.
The compiler also tests each length below a common cutoff that bounds
all chosen witnesses. It builds the final DFA from the union of these
two regular expressions. The period, the finite prefix, and the subset
construction can be large.

`ub-unary-dfa-sound` recovers both the monochrome certificate and
source parse from any accepting DFA run. `ub-unary-dfa-complete`
constructs a DFA run from a monochrome source parse.
`ub-full-unary-dfa-sound` and `ub-full-unary-dfa-complete` give the
same statements for the general finite grammar presentation.

Load the signatures in this order.

1. `cfg-unary-factorial.elf`, `cfg-unary-pump-words.elf`, and
   `cfg-unary-period.elf` establish the common-period theorem.
2. `cfg-unary-progressions.elf` and `cfg-unary-period-repeat.elf`
   verify exact progression languages and repeated period steps.
3. `cfg-unary-residue-search.elf`, `cfg-unary-residue-arith.elf`, and
   `cfg-unary-residue-scan.elf` establish the residue expressions.
4. `cfg-unary-prefix-scan.elf` and `cfg-unary-regular.elf` build and
   verify the finite prefix and final union.
5. `cfg-general-unary-regular.elf` lifts the compiler through CNF
   normalization. `cfg-unary-regular-examples.elf` checks a finite
   prefix and a progression expression.

Load this sequence after `cfg-dfa-intersection.elf`,
`cfg-noncontextfree-powers.elf`, `cfg-general-language.elf`,
`regex-reverse.elf`, `math/galois-nat-bounds.elf`,
`math/binomial-pointed.elf`, and `math/crt.elf`.
