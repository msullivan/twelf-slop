# Boolean products of deterministic automata

`computability/automata-product-index.elf` orders pairs of states by the
left component and then the right component. Every index in the product-sized
range decodes to a pair and every pair can be encoded.
`ap-index-injective` proves that two pairs with the same code have equal
components.

`computability/automata-product.elf` compiles two binary DFAs into one DFA
with exactly the product of the original state counts. It starts at the
pair of initial states. Each letter advances both components and the
acceptance bit is read from a supplied four-entry Boolean truth table.
The entries are ordered false/false, false/true, true/false, and true/true.
Choosing the entries gives intersection, union, difference, symmetric
difference, or any other binary Boolean operation. The compiler includes
every pair, including pairs unreachable from the initial state.

`computability/automata-product-correct.elf` proves that a path starting
at a coded pair finishes at the code of the two component endpoints.
`ap-product-correct` constructs the three acceptance derivations and the
truth-table witness for any word. `ap-product-exact` gives the same
truth-table witness for any supplied acceptance derivations.

Load the three files in the order above after
`computability/automata-nerode-table.elf` and `math/euclid.elf`.
