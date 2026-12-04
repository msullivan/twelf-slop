# A non-context-free four-block language

Consider binary words of the form `0^a 1 0^b 1 0^c 1 0^d`. The language accepts exactly those with an empty first block or with three equal later blocks. The theorem `oe-noncontextfree` takes any general binary CFG and returns a concrete word on which it disagrees with this language. The witness records either a language member rejected by the grammar or a grammar member with a certificate that the four-block language rejects it.

This language satisfies the ordinary pumping condition with pumping length four. A member with a nonempty first block can pump its first zero. Removing that zero either leaves the first block positive and the three equal later blocks intact, or makes the first block empty. A member with an empty first block and length at least four can pump any zero in a later block. The ordinary pumping condition therefore gives no contradiction.

The Ogden argument starts with exactly one zero in the first block and three equally long later blocks. It marks every zero in those later blocks. If a CFG rejects this word, the word is already a disagreement. If the CFG accepts it, doubling the selected factors gives another CFG member. Any alleged four-block membership of the doubled word requires exactly three delimiters, so neither copied factor can contain a delimiter. Each zero-only copy increases one block count. At least one copied factor contains a mark, so one later count increases. Two copies leave at least one of the three later counts untouched. The first block stays positive and the three later counts can no longer be equal.

## Files in load order

Load after `cfg-ogden-general.elf`.

- `cfg-ogden-example-language.elf` defines the four-block language and the exact counter scanner.
- `cfg-ogden-example-delimiters.elf` proves that copying cannot add a delimiter if the doubled word still has the required shape.
- `cfg-ogden-example-edits.elf` proves scanner transport across an added counter update.
- `cfg-ogden-example-tags.elf` defines the position policy and shows how to split its exact tags.
- `cfg-ogden-example-replay.elf` replays a doubled word and returns the exact two counter updates.
- `cfg-ogden-example-charge.elf` aligns the tag splits with those updated stages and explains which updates are harmless.
- `cfg-ogden-example-counterproof.elf` shows that preserving membership would make both updates harmless.
- `cfg-ogden-example-sample.elf` builds a marked sample for any threshold.
- `cfg-ogden-example-noncontextfree.elf` combines the results into the constructive disagreement theorem.
- `cfg-ogden-example-check.elf` checks a concrete disagreement with a one-state CNF grammar for all nonempty binary words. The sample has one zero in the first block and three zeros in each later block. The pumped disagreement has four zeros in the final block.
