# Regular intersection and difference for complete real-time DPDAs

`rp-product-build` takes a [complete real-time end-marked DPDA](pda-realtime-complement.md), a binary DFA, and a Boolean truth table. It constructs a complete real-time DPDA with paired finite controls and the original stack alphabet. Each input bit advances both controls and performs the original pushdown stack operation. At the end marker the pushdown component takes its end move and the DFA stays at the control reached after the last raw input bit.

`rp-run-forward` builds the product run from the two component runs. `rp-run-project` recovers synchronized component runs from any supplied product run. The synchronization certifies the component controls at each step and the exact logical stack shared by the original DPDA and the product.

`rp-eval-forward` and `rp-eval-project` prove that the product's acceptance bit is the truth-table result on the actual component bits. With `rp-intersection`, the product accepts precisely when both machines accept. With `rp-difference`, the product accepts precisely when the DPDA accepts and the DFA rejects. The corresponding `-preserve` and `-reflect` judgments expose these specialized membership implications.

## Files in load order

- `pda-realtime-product-table.elf` and `pda-realtime-product-lookup.elf` construct the paired control cells and recover their component lookup certificates.
- `pda-realtime-product-bits.elf` constructs the combined acceptance vector and assembles the finite machine.
- `pda-realtime-product-run.elf` gives the synchronized run constructions and projections.
- `pda-realtime-product-language.elf` and `pda-realtime-product-closures.elf` prove the exact Boolean semantics and regular intersection and difference.
- `pda-realtime-product-examples.elf` loads after `pda-realtime-complement-examples.elf`. With a DFA for words ending in `1`, the intersection accepts `001` and rejects `0`; the difference accepts `0` and rejects `001`. Both positive memberships are reflected to the original machines.
