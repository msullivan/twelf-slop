# Complete real-time DPDA comparison with a finite CFG

`rfc-compare` takes a complete real-time deterministic pushdown machine and a general CFG finiteness certificate. `rfc-compare-trie` takes an exact accepted-word trie in place of the finiteness certificate. Each entry point builds the finite grammar's verified minimal DFA once, decides inclusion in both directions, and returns an equivalence decision. The construction preserves the existing real-time machine's input and acceptance conventions.

- `rfc-pushdown-contained-sound` turns a positive DPDA evaluation into an actual original CFG derivation when pushdown inclusion holds.
- `rfc-grammar-contained-sound` turns an original CFG derivation into a positive DPDA evaluation when grammar inclusion holds.
- A negative pushdown inclusion result carries a positive DPDA evaluation and an exact rejection witness for the original CFG. A negative grammar inclusion result carries an original CFG derivation and a negative DPDA evaluation. Each directional result certifies a minimum word length.
- The equivalence decision chooses a shortest disagreement across both directions. It favors the pushdown direction on a length tie. `rfc-shortest-refute` uses the directional minima or positive inclusion certificates to rule out any strictly shorter original discrepancy.

The example file confirms how original epsilon evidence appears in both discrepancy directions. The grammar-direction example has an executable query.
