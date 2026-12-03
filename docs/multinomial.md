# Words with prescribed letter counts

An ordered list of counts fixes the alphabet and the number of occurrences of
each letter. A word chooses a letter at each position and decrements that
letter's remaining count. The empty word requires all remaining counts to be
zero, so zero-count letters remain part of the alphabet.

`mw-split` returns the mask of first-letter positions and the residual word
over the remaining alphabet. A one marks the first letter. A zero marks a
position supplied by the residual word. `mw-merge` reconstructs a word from
any such mask and residual word of the mask's zero count. Both constructions
return the same weaving judgment.
[Prescribed-count words and weaving](../math/multinomial-word.elf)
