# Right-linear grammars for finite CFG set operations

`gcs-compile` takes two finite general binary CFGs and a Boolean truth table. It constructs the corresponding product of their minimized complete DFAs and compiles that product to an actual right-linear grammar. `gcs-compile-tries` accepts exact word tries in place of finiteness certificates, and `gcs-compile-min` accepts already compiled inputs.

The generic transport exposes the two original membership bits behind any derivation in the compiled grammar. An accepting bit comes with an original grammar derivation. A rejecting bit comes with a negative evaluation in an exact original trie. The reverse transport constructs a derivation in the compiled grammar whenever those source witnesses satisfy the truth table.

`gcs-intersection-forward` and `gcs-intersection-back` specialize the transport to original derivations in both grammars. `gcs-difference-forward` and `gcs-difference-back` specialize it to an original left derivation and an exact right rejection. The refutation theorems rule out proposed output derivations using incompatible original evidence. Both operations inherit any certified left input length cutoff, so both output languages are finite. Other truth tables can also be compiled, including ones whose output contains the complement of the input union.

The executable epsilon example checks the product and right-linear compiler concretely. A separate total theorem transports the original grammar witnesses for epsilon given the exact tries of the epsilon and empty fixtures.
