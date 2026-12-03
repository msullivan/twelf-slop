# Catalan counting

A word encodes opening parentheses by ones and closing parentheses by
zeros. The Dyck validity judgment records the starting height and
forbids a closing parenthesis at height zero. A word that starts at
height zero and has equal numbers of ones and zeros is balanced
exactly when it satisfies this judgment.

The height recurrence counts valid words at every starting height,
word length, and number of opening parentheses. A step adds the
counts for the allowed first symbols. Checked ranking and unranking
give a bijection with the interval of exactly that size. Rank zero for
three opening and three closing parentheses is `()()()`, and the
checked count is five.
[Dyck words and recurrence](../math/catalan-path.elf) ·
[Unranking and uniqueness](../math/catalan-unrank.elf)

`math/catalan-reflection.elf` checks the reflection bijection used for
Catalan counting. A word of length (2K) with (K) opens either satisfies
the Dyck prefix condition or reflects to a word with (K+1) opens. The
reflection swaps opens and closes through the first prefix ending below
zero. Every word of length (2K) with (K+1) opens has a reflected
preimage among the invalid balanced words. The reverse scan swaps through
the first excess opening in the image. Twelf checks existence in both
directions, uniqueness, and disjointness from valid paths.
