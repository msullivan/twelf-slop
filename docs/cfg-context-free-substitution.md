# Context-free substitution

For a general binary CFG and two arbitrary general binary helper CFGs, `fs-compile` builds the grammar that substitutes the corresponding helper language for each source letter. A helper may be recursive, ambiguous, empty, or nullable. The source may also derive the empty word.

`fs-word` records one helper CFG membership per source letter and an exact concatenation of their yields. `fs-language-preserve` turns source membership and any given `fs-word` into compiled membership. `fs-language-reflect` consumes a compiled membership derivation and returns an original word, its source membership, and all of its accepted factors. Reflecting a parse recovers one decomposition from that parse.

The compiler puts both helper grammars in a disjoint range and the rewritten source in a third range. The source rules reuse the regular substitution compiler’s terminal-to-helper row transformation and its exact row and production lookup lemmas. This construction transports helper parses directly, including epsilon derivations.

## Files in load order

After `cfg-regular-substitution-transport.elf`:

- `cfg-context-free-substitution-factors.elf` defines helper membership and exact factor sequences, including split and join.
- `cfg-context-free-substitution-helpers.elf` builds the disjoint helper pair and proves how to transport its derivations.
- `cfg-context-free-substitution-compile.elf` builds the combined finite grammar and its source lookup certificate.
- `cfg-context-free-substitution-transport.elf` proves both derivation directions.
- `cfg-context-free-substitution-language.elf` gives the public preservation and reflection theorems.

The final `cfg-context-free-substitution-examples.elf` loads after `cfg-regular-substitution-examples.elf`. Its round trip substitutes `{0ⁿ1ⁿ | n ≥ 0}` for `0` and `{ε}` for `1`, producing `01` from source word `01` with factors `01` and `ε`.
