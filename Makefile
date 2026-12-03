MLTON ?= mlton
SML ?= sml
TWELF_SERVER ?= $(shell command -v twelf-server 2>/dev/null || printf "%s/.local/bin/twelf-server" "$$HOME")
GELF_SIGNATURES := build/lists.elf build/list-structural.elf build/list-combination.elf build/collections.elf build/algebra.elf \
    build/rational-field.elf build/polynomials.elf build/polynomials-rational.elf build/sorting.elf build/merge-sort.elf build/natural-merge-sort.elf build/natural-descending-sort.elf \
    build/finite-lagrange.elf build/necklace-polya.elf build/group-cauchy.elf \
    build/group-cauchy-action.elf build/group-cauchy-theorem.elf \
    build/necklace-binary-geometry.elf build/necklace-alphabet-geometry.elf \
    build/necklace-binary-orbits.elf build/necklace-alphabet-orbits.elf \
    build/necklace-binary-burnside.elf build/necklace-alphabet-burnside.elf
GELF_SIGNATURES += build/necklace-alphabet-incidence.elf build/necklace-content-incidence.elf \
    build/necklace-content-orbits.elf build/necklace-content-burnside.elf
GELF_SIGNATURES += build/sylow-containment.elf build/sylow-p-fixed.elf build/sylow-runtime-lagrange.elf build/sylow-fixed-coset.elf build/group-sylow.elf build/group-subset-orbit.elf build/group-subset-action.elf build/group-conjugation.elf build/association-map-cost.elf build/association-map-domain.elf build/association-map-equality.elf build/association-map-operations.elf build/association-map.elf build/list-order.elf build/automata-monoid.elf build/list-update.elf build/list-flatten.elf build/list-scan.elf build/list-dedup.elf build/vector-list.elf build/list-partition.elf build/list-laws.elf build/vector-combination.elf build/galois.elf build/natural-lists.elf build/tree-structural.elf build/finite-iteration.elf build/tree-folds.elf build/tree-balanced.elf build/automata-nerode.elf

GELF_SIGNATURES += build/group-runtime-quotient.elf build/group-central-order-p.elf build/group-exact-order.elf build/group-power-subgroup.elf build/group-prime-square.elf build/group-central-quotient.elf build/group-central-cyclic.elf build/group-prime-cyclic.elf build/bst-maps.elf build/sylow-normalizer.elf build/sylow-subgroup-product.elf build/sylow-normalizer-product.elf build/sylow-count.elf build/sylow-congruence.elf build/bst-delete.elf build/bst-rotation.elf build/bst-avl.elf build/bst-avl-delete.elf

build/list-run-length.elf: templates/list-run-length.gelf templates/list-run-length-laws.gelf
