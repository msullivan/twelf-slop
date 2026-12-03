# An exponential state lower bound for binary DFAs

The language family consists of words whose nth symbol from the end is
`1`, for `n ≥ 1`. Twelf uses the zero-based distance `N = n − 1`,
the number of symbols after the selected one. A word too short to
contain that position has no witness of membership.

`dx-state-lower-bound` proves that any binary DFA recognizing exactly
this language has at least `2^(N+1)` states. Recognition supplies both
directions between DFA acceptance and the selected-symbol judgment.
The theorem also accepts a certified Thompson compilation of the
expression described below.

## Finite injection

`dx-enum-build` lists all binary words of length `N + 1`. Each
successor enumeration consists of the zero-prefixed and one-prefixed
copies of the preceding enumeration, so the count doubles at each
step. `dx-enum-cover` proves that every word of the given length
occurs, and `dx-enum-nodup` proves that none occurs twice.

For two distinct words of length `N + 1`, choose their first differing
symbol. Appending a common suffix of zeros moves that symbol to the
selected position from the end. `dx-separator` implements this
construction recursively and certifies the resulting opposite symbols.
If both prefixes reached the same DFA state, the common suffix would
give the same acceptance bit in both runs. Exact recognition
contradicts that equality. The finite map from prefix positions to
reached states is therefore injective, which gives the cardinality bound.

## A linear expression

`dx-expression-build` produces the expression `(0|1)* 1 (0|1)^N`.
The final exponent abbreviates concatenation of `N` copies of the
one-symbol union. `dx-expression-sound` and `dx-expression-complete`
prove that the expression matches exactly the end-position language.
`dx-expression-size` counts exactly `4N + 8` syntax-tree nodes,
counting each literal, epsilon, union, concatenation, and star as one
node. `dx-compiled-state-lower-bound` specializes the exponential bound
to a DFA certified by the existing Thompson compiler.

## Verification and load order

Load the [DFA minimization](automata-min.md) development through
`automata-min-bound.elf`, the
[canonical DFA table](automata-canonical.md) development through
`automata-canonical-strict.elf`, and the
[regular-expression conversion](automata.md) development through
`automata-regex-dfa.elf`. Then load these signatures in order:

1. [Selected symbol and distinguishing suffixes](../computability/automata-exponential-suffix.elf)
2. [Exact-length enumeration](../computability/automata-exponential-words.elf)
3. [Duplicate-free enumeration](../computability/automata-exponential-distinct.elf)
4. [Small expression and syntax size](../computability/automata-exponential-regex.elf)
5. [DFA state lower bound](../computability/automata-exponential-bound.elf)
6. [Executable examples](../computability/automata-exponential-examples.elf)

Twelf checks the universal theorems in the empty LF context. The
queries check a four-word enumeration of length two, the suffix `0`
distinguishing `01` from `00`, and the twelve-node expression for
the second-to-last symbol.
