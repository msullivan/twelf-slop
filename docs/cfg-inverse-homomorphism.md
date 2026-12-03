# Transducer product for inverse context-free homomorphisms

For two fixed binary images, the asynchronous transducer `ih-run` reads one input letter when idle and loads the corresponding image. It emits that image one symbol at a time before reading another input letter. An empty image consumes input without emitting output. `ih-hom-run` and `ih-run-hom` prove both directions between idle-to-idle runs and the existing word homomorphism relation.

The state inventory contains idle and every nonempty suffix of either image. `ih-state-inventory-find` and `ih-state-inventory-sound` give both directions of the finite enumeration. `ih-run-cut` factors a run at any output split, including a split in the middle of one image, and gives the corresponding input split. `ih-run-append` combines compatible subruns. `ih-run-one-output` and `ih-one-output-run` characterize a one-letter output as a silent prefix, one emission, and a silent suffix.

`ih-cfg-product` is an abstract CFG and transducer product. Each item is a source nonterminal with start and end transducer states. The binary rule joins matching endpoints, and the terminal rule consumes a run emitting that terminal. `ih-cfg-product-sound` and `ih-cfg-product-complete` recover exactly a source derivation and the corresponding run in both directions. The top-level `ih-general-inverse-build` and `ih-general-inverse-read` relate this abstract product to the original general CFG's language under the fixed homomorphism.

The abstract product is the semantic part of the inverse closure construction. A compiler producing a finite concrete CFG remains open in this development. Its required rule classes are a finite table of state-pair silent-run items, terminal emissions joined with silent runs, and source binary rules crossed with the finite choices of middle state.

Load after `regex-homomorphism.elf`, `cfg-star-joins.elf`, and `cfg-general-language.elf`.

1. `computability/homomorphism-suffix-transducer.elf`
2. `computability/homomorphism-transducer-cut.elf`
3. `computability/homomorphism-transducer-states.elf`
4. `computability/homomorphism-transducer-state-lookup.elf`
5. `computability/homomorphism-transducer-one-output.elf`
6. `computability/cfg-homomorphism-product-semantics.elf`
7. `computability/cfg-inverse-homomorphism-semantics.elf`
8. `computability/cfg-inverse-homomorphism-semantics-examples.elf` after `cfg-reverse-examples.elf`

The closed tests use the erasing image `h(0) = ε` and the two-letter image `h(1) = 01`. They recover a source derivation of `01` from `010`, check an entirely erased word, and check the three-state inventory.
