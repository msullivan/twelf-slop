# Ogden’s lemma for binary context-free languages

A positional mask is a binary word with one bit for each symbol of the input word. A one bit marks the corresponding position. The `og-bits` judgment certifies both the pairing and the exact count of marked positions.

For a binary CNF grammar with (N) nonterminals, let (P=2^N). Given a member (w) with at least (P+1) marked positions, `og-cnf-lemma` returns five factors (w=uvxyz) and the matching five-way split of the original mask. The returned positional witnesses and positive sum show that (v) and (y) together contain at least one marked position. The middle mask proves that (vxy) contains at most (P) marked positions. For each natural (k), `og-cnf-pump` returns (uv^kxy^kz), its exact power and concatenation witnesses, and its membership proof.

The parse proof counts only branch nodes whose two children each contain a marked leaf. A subtree of marked height (h) has at most (2^h) marked leaves, so a word with more than (P) marks supplies a subtree of marked height (N). The selected branch in that subtree has (N+1) recorded nonterminal labels. A repeated label gives a self-context whose siblings include a marked leaf. The formal trace retains the positions of the skipped binary descents and the separate masks of their siblings, so it can reconstruct the actual five factors.

For a general binary CFG, `og-full-bound-build` normalizes the grammar and computes the threshold independently of the word. The bound (P+1) uses the normalized grammar’s nonterminal count. `og-full-lemma` preserves the exact original word and mask through normalization. `og-full-pump` reflects each pumped CNF membership into the original grammar.

## Files in load order

- `cfg-ogden-marks.elf`, `cfg-ogden-height.elf`, and `cfg-ogden-bound.elf` define exact masks, the marked height, and its counting bound.
- `cfg-ogden-path.elf`, `cfg-ogden-trace.elf`, `cfg-ogden-cycle.elf`, and `cfg-ogden-pump.elf` find a bounded marked self-context in the parse.
- `cfg-ogden-fringe.elf` and `cfg-ogden-mask-count.elf` read aligned word and mask fringes, then recover the mark count inside each hole.
- `cfg-ogden-word.elf` states the CNF factorization and arbitrary-repetition theorems.
- `cfg-ogden-general.elf` transports the result through checked general CFG normalization.
- `cfg-ogden-examples.elf` uses the example grammar from `cfg-pumping-examples.elf`. With mask `0111` on `0000`, count zero yields `000` and count two yields `00000`.
