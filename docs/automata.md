# Finite automata and regular expressions

## A verified derivative matcher

[The regular-expression signature](../computability/regex.elf) defines
expressions over the binary alphabet. It represents membership using the
usual inductive rules for union, concatenation, and Kleene star. A star
derivation uses nonempty repetitions, since empty repetitions can always
be discarded. This gives a single empty-word case for a star.

The synchronous matcher `re-accept` computes a Brzozowski derivative for
each input symbol and tests the final expression for nullability. All
three operations are total. The concatenation derivative uses the
right-hand derivative only when the left operand is nullable. The star
derivative concatenates the operand's derivative with the original
star. The implementation uses direct regular-expression syntax and can
construct large residual expressions.

[The correctness signature](../computability/regex-correct.elf) proves
that nullability agrees exactly with empty-word membership and that each
derivative recognizes exactly the language left after removing its
symbol. The theorems `re-accept-sound` and `re-accept-complete` then prove
that the Boolean matcher accepts exactly the expression's inductive
language. The example queries accept `0101` and reject `010` for
`(01)*`.

Load `regex.elf`, followed by `regex-correct.elf`.
