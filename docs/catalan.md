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
