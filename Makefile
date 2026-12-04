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

GELF_SIGNATURES += build/bst-avl-complexity.elf build/bst-avl-update-cost.elf build/list-fusion.elf build/vector-slices.elf build/list-windows.elf build/bst-avl-rotation-budget.elf build/list-segment.elf build/list-run-length.elf build/list-group-by.elf build/list-intercalate.elf build/list-chunks.elf build/list-transpose.elf build/list-matrix-append.elf build/list-matrix-delete.elf build/list-matrix-zip.elf build/list-matrix-slice.elf build/list-matrix-update.elf build/list-matrix-product.elf build/list-matrix-dot-distribution.elf build/list-matrix-add.elf build/list-matrix-product-transpose.elf build/list-matrix-block.elf build/list-matrix-kronecker.elf build/list-matrix-kronecker-mixed.elf build/list-matrix-power.elf build/list-matrix-trace.elf build/list-matrix-diagonal.elf build/list-matrix-direct-sum.elf build/list-matrix-block-trace.elf

GELF_SIGNATURES += build/bst-order-statistics.elf build/bst-interval.elf build/bst-range.elf build/bst-range-pruned.elf build/bst-avl-cached.elf build/bst-avl-cache-range.elf build/bst-split.elf build/bst-avl-join.elf build/bst-avl-split.elf build/bst-avl-union.elf build/bst-avl-setops.elf build/bst-avl-algebra.elf build/bst-avl-spine-cost.elf build/bst-avl-cache-join-split.elf build/bst-avl-ordinal-split.elf build/bst-avl-ordinal-slice.elf build/bst-avl-splice.elf build/bst-avl-reverse.elf build/bst-avl-rotate.elf build/bst-avl-index-update.elf build/bst-avl-range-reverse.elf build/bst-avl-move.elf build/bst-avl-sequence-map.elf build/bst-avl-sequence-filter.elf build/bst-avl-sequence-zip.elf build/bst-avl-sequence-fold.elf build/bst-avl-sequence-scan.elf build/bst-avl-sequence-merge.elf build/bst-avl-sequence-mergesort.elf build/bst-avl-adaptive-sort.elf build/bst-avl-desc-fast.elf build/bst-avl-natural-runs.elf build/bst-avl-natural-sort.elf build/bst-avl-natural-work.elf build/bst-avl-natural-work-bound.elf build/bst-avl-linear-rebuild.elf build/bst-avl-linear-natural-sort.elf build/bst-avl-linear-cursor-cost.elf build/bst-avl-cursor-split-bound.elf build/bst-avl-cursor-perfect-form.elf build/bst-avl-expanded-natural-cost.elf

.PHONY: all check test-gelf smlnj
GELF_SIGNATURES += build/vector-gather.elf build/vector-permutations.elf
GELF_SIGNATURES += build/list-matrix-determinant-two.elf build/list-matrix-inverse-two.elf build/list-matrix-inverse-two-laws.elf build/list-matrix-determinant-three.elf build/list-matrix-adjugate-three.elf build/list-matrix-inverse-three.elf build/list-matrix-leibniz.elf build/list-matrix-leibniz-specialize.elf build/list-matrix-leibniz-transpose.elf build/list-matrix-leibniz-duplicate.elf build/list-matrix-leibniz-row-linearity.elf build/list-matrix-leibniz-row-replace.elf build/list-matrix-leibniz-row-swap.elf build/list-matrix-leibniz-upper.elf build/list-matrix-leibniz-expand.elf build/list-matrix-leibniz-elimination.elf build/list-matrix-field-pivot.elf build/list-matrix-field-kernel.elf
GELF_SIGNATURES += build/runtime-frattini-cosets.elf
GELF_SIGNATURES += build/vector-enumeration.elf build/group-runtime-algebra.elf \
    build/runtime-group-center-count.elf build/runtime-group-cyclic-count.elf build/runtime-group-cyclic-algebra.elf
all: build/gelf

build:
	mkdir -p $@

build/gelf: gelf/gelf.mlb gelf/gelf.sml gelf/main.sml | build
	$(MLTON) -output $@ gelf/gelf.mlb

smlnj:
	printf '%s\n' 'val ok = CM.make "gelf/sources.cm";' \
	  'val () = OS.Process.exit (if ok then OS.Process.success else OS.Process.failure);' | $(SML)

$(GELF_SIGNATURES): build/%.elf: instances/%.elf.in build/gelf
	@temporary=$$(mktemp "$@.XXXXXX") && \
	trap 'rm -f "$$temporary"' EXIT HUP INT TERM && \
	build/gelf "$<" > "$$temporary" && mv "$$temporary" "$@"

build/lists.elf: templates/list.gelf templates/list-map.gelf
build/list-laws.elf: templates/list-membership.gelf templates/list-membership-decision.gelf \
    templates/list-permutation.gelf templates/list-fold.gelf templates/list-fold-permutation.gelf \
    templates/list-filter.gelf templates/list-filter-permutation.gelf

build/list-structural.elf: templates/list-structural.gelf templates/list-append-laws.gelf templates/list-reverse-laws.gelf templates/list-split-laws.gelf templates/list-lookup-laws.gelf

build/list-combination.elf: templates/pair.gelf templates/list.gelf templates/list-structural.gelf templates/list-zip.gelf templates/list-subsequence.gelf templates/list-map.gelf templates/list-map-length.gelf templates/list-map-compose.gelf

build/list-partition.elf: templates/list-partition-laws.gelf
build/list-fusion.elf: templates/list-filter.gelf templates/list-filter-fusion.gelf templates/list-membership.gelf templates/list-filter-map.gelf templates/list-fold.gelf templates/list-fold-fusion.gelf templates/list-interleave.gelf
build/list-windows.elf: templates/list-window-prefix.gelf templates/list-window-search.gelf templates/list-window-reconstruction.gelf
build/list-segment.elf: templates/list-segment.gelf templates/list-segment-lookup.gelf
build/list-run-length.elf: templates/list-run-length.gelf templates/list-run-length-laws.gelf templates/list-run-length-count.gelf templates/list-run-length-append.gelf
build/list-group-by.elf: templates/list.gelf templates/list-structural.gelf templates/list-append-laws.gelf templates/list-map.gelf templates/list-group-by.gelf templates/list-group-by-laws.gelf
build/list-intercalate.elf: templates/list-intersperse.gelf templates/list-structural.gelf templates/list-append-laws.gelf templates/list-intercalate.gelf templates/list-flatten-index.gelf
build/list-chunks.elf: templates/list-chunks.gelf templates/list-chunks-index.gelf
build/list-transpose.elf: templates/list-transpose.gelf templates/list-transpose-laws.gelf templates/list-transpose-lookup.gelf
build/list-matrix-append.elf: templates/list-matrix-append.gelf templates/list-matrix-append-transpose.gelf templates/list-matrix-append-lookup.gelf templates/list-split-laws.gelf templates/list-lookup-laws.gelf
build/list-matrix-delete.elf: templates/list-delete-at.gelf templates/list-matrix-delete.gelf templates/list-matrix-delete-transpose.gelf templates/list-matrix-delete-lookup.gelf
build/list-matrix-zip.elf: templates/list.gelf templates/list-structural.gelf templates/list-append-laws.gelf templates/list-split-laws.gelf templates/list-lookup-laws.gelf templates/list-transpose.gelf templates/list-transpose-laws.gelf templates/list-transpose-lookup.gelf templates/list-matrix-zip.gelf templates/list-matrix-map.gelf
build/list-matrix-slice.elf: templates/list-segment.gelf templates/list-segment-lookup.gelf templates/list-exact-slice.gelf templates/list-matrix-slice.gelf
build/list-matrix-update.elf: templates/list-update.gelf templates/list-matrix-update.gelf templates/list-matrix-update-frame.gelf templates/list-matrix-update-transpose.gelf
build/list-matrix-product.elf: templates/list-matrix-product.gelf templates/list-matrix-product-lookup.gelf templates/list-matrix-identity.gelf templates/list-matrix-identity-laws.gelf templates/list-matrix-product-unique.gelf templates/list-matrix-identity-unique.gelf
build/list-matrix-dot-distribution.elf: templates/list-matrix-dot-distribution.gelf templates/list-matrix-dot-compose.gelf templates/list-matrix-assoc.gelf
build/list-matrix-add.elf: templates/list-matrix-add.gelf templates/list-matrix-distribute.gelf templates/list-matrix-zero.gelf templates/list-matrix-absorption.gelf templates/list-matrix-add-unique.gelf templates/list-matrix-add-laws.gelf
build/list-matrix-product-transpose.elf: templates/list-matrix-product-transpose.gelf
build/list-matrix-block.elf: templates/list-matrix-block.gelf templates/list-matrix-product-joins.gelf
build/list-matrix-kronecker.elf: templates/list-matrix-kronecker.gelf templates/list-matrix-kronecker-lookup.gelf templates/list-matrix-kronecker-transpose.gelf templates/list-matrix-kronecker-unique.gelf templates/list-matrix-scale.gelf templates/list-matrix-scale-transpose.gelf
build/list-matrix-kronecker-mixed.elf: templates/list-matrix-kronecker-dot.gelf templates/list-matrix-kronecker-rows.gelf templates/list-matrix-kronecker-mixed.gelf templates/list-suffix-lookup.gelf templates/list-matrix-extensional.gelf templates/list-matrix-kronecker-mixed-equality.gelf templates/scalar-mul-interchange.gelf
build/list-matrix-power.elf: templates/list-matrix-power.gelf templates/list-matrix-identity-lookup.gelf templates/list-matrix-power-walk.gelf
build/list-matrix-trace.elf: templates/list-matrix-trace.gelf templates/list-matrix-total-sum.gelf templates/list-matrix-trace-cyclic.gelf templates/list-matrix-entrywise-product.gelf
build/list-matrix-diagonal.elf: templates/list-matrix-diagonal.gelf templates/list-matrix-diagonal-product.gelf templates/list-matrix-diagonal-power.gelf templates/list-matrix-diagonal-lookup.gelf
build/list-matrix-direct-sum.elf: templates/list-matrix-direct-sum.gelf templates/list-matrix-direct-sum-lookup.gelf templates/list-matrix-direct-sum-transpose.gelf templates/list-matrix-direct-sum-dots.gelf templates/list-matrix-direct-sum-product.gelf templates/list-matrix-direct-sum-power.gelf
build/list-matrix-block-trace.elf: templates/list-matrix-direct-sum-trace.gelf templates/list-matrix-kronecker-trace-split.gelf templates/list-matrix-kronecker-trace.gelf templates/list-matrix-kronecker-identity.gelf templates/list-matrix-kronecker-power.gelf templates/list-matrix-kronecker-power-trace.gelf
build/list-matrix-determinant-two.elf: templates/list.gelf templates/list-structural.gelf templates/list-append-laws.gelf templates/list-transpose.gelf templates/list-transpose-laws.gelf templates/list-matrix-append.gelf templates/list-matrix-product.gelf templates/list-matrix-product-unique.gelf templates/list-matrix-determinant-two.gelf templates/list-matrix-dot-distribution.gelf templates/scalar-mul-interchange.gelf templates/list-matrix-determinant-two-ring.gelf templates/list-matrix-determinant-two-product.gelf
build/list-matrix-inverse-two.elf: templates/list-matrix-adjugate-two.gelf templates/list-matrix-inverse-two.gelf templates/list-matrix-inverse-two-obstruction.gelf
build/list-matrix-inverse-two-laws.elf: templates/list-matrix-identity.gelf templates/list-matrix-identity-laws.gelf templates/list-matrix-dot-compose.gelf templates/list-matrix-assoc.gelf templates/list-matrix-product-transpose.gelf templates/list-matrix-two-inverse-laws.gelf
build/list-matrix-determinant-three.elf: templates/list-matrix-determinant-three.gelf templates/list-matrix-determinant-three-laws.gelf templates/list-matrix-determinant-three-laplace.gelf
build/list-matrix-adjugate-three.elf: templates/list-matrix-adjugate-three.gelf templates/list-matrix-adjugate-three-right.gelf templates/list-matrix-adjugate-three-left.gelf
build/list-matrix-inverse-three.elf: templates/list-matrix-scale.gelf templates/list-matrix-scale-transpose.gelf templates/list-matrix-scale-product.gelf templates/list-matrix-inverse-three.gelf
build/list-matrix-leibniz.elf: templates/list-split-laws.gelf templates/list-lookup-laws.gelf templates/list-matrix-leibniz.gelf
build/list-matrix-leibniz-specialize.elf: templates/list-matrix-leibniz-compare.gelf templates/list-matrix-leibniz-specialize.gelf
build/list-matrix-leibniz-transpose.elf: templates/list-transpose-lookup.gelf templates/list-matrix-leibniz-transpose.gelf templates/vec.gelf templates/vec-gather.gelf templates/vec-permuted-product.gelf templates/list-matrix-leibniz-transpose-product.gelf templates/scalar-mul-interchange.gelf templates/list-matrix-leibniz-transpose-sum.gelf
build/list-matrix-leibniz-duplicate.elf: templates/vec.gelf templates/vec-gather.gelf templates/list-matrix-leibniz-row-symmetry.gelf templates/list-matrix-leibniz-row-cancel.gelf templates/list-matrix-leibniz-duplicate-rows.gelf
build/list-matrix-leibniz-row-linearity.elf: templates/list-matrix-leibniz-row-add-terms.gelf templates/list-matrix-leibniz-row-add.gelf templates/list-matrix-leibniz-row-scale.gelf
build/list-matrix-leibniz-row-replace.elf: templates/list-update.gelf templates/list-matrix-leibniz-row-replace.gelf templates/list-matrix-leibniz-row-replace-det.gelf
build/list-matrix-leibniz-row-swap.elf: templates/list-matrix-leibniz-row-swap.gelf templates/list-matrix-leibniz-row-swap-det.gelf
build/list-matrix-leibniz-upper.elf: templates/list-matrix-leibniz-upper-terms.gelf templates/list-matrix-leibniz-upper-det.gelf templates/list-matrix-leibniz-upper-corollaries.gelf
build/list-matrix-leibniz-expand.elf: templates/list-matrix-row-combination.gelf templates/list-matrix-leibniz-expand-row.gelf templates/list-matrix-leibniz-expand-all.gelf templates/list-matrix-leibniz-expand-path.gelf templates/list-matrix-leibniz-permute-aux.gelf templates/list-matrix-leibniz-permute.gelf templates/list-matrix-leibniz-expand-flat.gelf templates/list-matrix-leibniz-flat-members.gelf templates/list-matrix-leibniz-flat-follow.gelf templates/list-matrix-leibniz-flat-origin.gelf templates/list-matrix-leibniz-flat-sound.gelf templates/list-matrix-leibniz-flat-distinct.gelf templates/list-matrix-leibniz-factorial-sum.gelf templates/list-matrix-leibniz-flat-prune.gelf templates/list-matrix-leibniz-factorial-members.gelf templates/list-matrix-leibniz-factorial-match.gelf templates/list-matrix-leibniz-factorial-distinct.gelf templates/list-matrix-leibniz-reindex.gelf templates/list-matrix-leibniz-product-reindex.gelf templates/list-matrix-leibniz-reindex-distinct.gelf templates/list-matrix-leibniz-factorial-distinct-bridge.gelf templates/list-matrix-leibniz-product-det.gelf
build/list-matrix-leibniz-elimination.elf: templates/list-matrix-leibniz-row-operations.gelf templates/list-matrix-leibniz-elimination.gelf
build/list-matrix-field-pivot.elf: templates/list-matrix-field-pivot.gelf templates/list-matrix-field-pivot-search.gelf templates/list-matrix-field-pivot-clear.gelf templates/list-matrix-field-pivot-tail.gelf templates/list-matrix-field-pivot-transcript.gelf templates/list-matrix-field-pivot-place.gelf templates/list-matrix-field-pivot-phase.gelf templates/list-matrix-field-triangularize.gelf templates/list-matrix-field-triangularize-det.gelf
build/list-matrix-field-kernel.elf: templates/list-matrix-kernel.gelf templates/list-matrix-upper-kernel.gelf
build/list-matrix-field-kernel.elf: templates/list-matrix-kernel-operations.gelf templates/list-matrix-kernel-det.gelf \
  templates/list-matrix-field-solve.gelf templates/list-matrix-field-solve-nonsingular.gelf templates/list-matrix-field-solve-actions.gelf \
  templates/list-matrix-field-solve-rhs.gelf templates/list-matrix-field-solve-transcript.gelf templates/vec-permute.gelf \
  templates/list-matrix-field-inverse.gelf templates/list-matrix-field-inverse-two-sided.gelf templates/list-matrix-field-solution-laws.gelf

build/list-dedup.elf: templates/list-dedup.gelf

build/list-scan.elf: templates/list-scan.gelf

build/automata-monoid.elf: templates/monoid-recognizer.gelf templates/monoid-syntactic-factor.gelf

build/list-flatten.elf: templates/list.gelf templates/list-membership.gelf templates/list-map.gelf \
    templates/list-flatten.gelf templates/list-flatten-append.gelf templates/list-flat-map.gelf

build/vector-combination.elf: templates/vec.gelf templates/vec-map.gelf templates/vec-map-identity.gelf templates/vec-map-compose.gelf templates/vec-zip.gelf

build/vector-list.elf: templates/vec-list.gelf templates/list-append-laws.gelf

build/list-update.elf: templates/list-update.gelf templates/vec-list-update.gelf

build/list-order.elf: templates/list-lex.gelf templates/list-shortlex.gelf

build/association-map.elf: templates/association-map.gelf

build/association-map-operations.elf: templates/association-union.gelf templates/association-restrict.gelf

build/association-map-equality.elf: templates/association-equality.gelf

build/association-map-domain.elf: templates/association-domain.gelf

build/association-map-cost.elf: templates/association-cost.gelf templates/association-union-cost.gelf

build/bst-maps.elf: templates/pair.gelf templates/tree.gelf templates/bst-map.gelf \
    templates/bst-map-laws.gelf templates/bst-association.gelf

build/bst-delete.elf: templates/bst-delete.gelf templates/bst-delete-laws.gelf templates/bst-association-writes.gelf

build/bst-rotation.elf: templates/list.gelf templates/list-structural.gelf templates/list-append-laws.gelf \
    templates/tree-traversal.gelf templates/bst-rotation.gelf

build/bst-avl.elf: templates/tree-measures.gelf templates/bst-avl.gelf templates/bst-avl-insert.gelf \
    templates/bst-avl-insert-laws.gelf

build/bst-avl-delete.elf: templates/bst-avl-shrink.gelf templates/bst-avl-delete.gelf \
    templates/bst-avl-delete-laws.gelf

build/bst-avl-complexity.elf: templates/bst-avl-cost.gelf templates/bst-avl-size-bound.gelf \
    templates/bst-avl-log-bound.gelf

build/bst-avl-update-cost.elf: templates/bst-avl-update-cost.gelf templates/bst-avl-update-bounds.gelf

build/bst-avl-rotation-budget.elf: templates/bst-avl-local-budget.gelf templates/bst-avl-delete-rotation-bound.gelf \
    templates/bst-avl-insert-rotation-bound.gelf

build/bst-order-statistics.elf: templates/bst-order-statistics.gelf templates/bst-order-statistic-laws.gelf \
    templates/bst-rank-count.gelf templates/list-split-laws.gelf templates/list-lookup-laws.gelf \
    templates/list-reverse-laws.gelf templates/tree-traversal-laws.gelf

build/bst-interval.elf: templates/bst-interval-count.gelf templates/bst-order-statistic-cost.gelf
build/bst-range.elf: templates/bst-range.gelf templates/bst-range-membership.gelf templates/list-segment.gelf \
    templates/list-membership.gelf

build/bst-range-pruned.elf: templates/bst-range-pruned.gelf templates/bst-range-pruned-laws.gelf \
    templates/bst-range-order.gelf templates/bst-range-pruned-equality.gelf templates/bst-range-pruned-cost.gelf \
    templates/bst-range-pruned-fringe.gelf

build/bst-avl-cached.elf: templates/bst-avl-cache.gelf templates/bst-avl-cache-update.gelf templates/bst-avl-cache-query.gelf \
    templates/bst-avl-cache-cost.gelf templates/bst-avl-cache-run.gelf \
    templates/bst-avl-cache-validate.gelf \
    templates/bst-avl-validate-balance.gelf templates/bst-avl-validate-order.gelf templates/bst-avl-validate-cached.gelf

build/bst-avl-cache-range.elf: templates/bst-avl-cache-interval.gelf templates/bst-avl-cache-report.gelf

build/bst-split.elf: templates/bst-split.gelf templates/bst-split-membership.gelf templates/bst-split-inorder.gelf \
    templates/bst-split-rejoin.gelf templates/bst-split-rejoin-lookup.gelf

build/bst-avl-join.elf: templates/bst-avl-join.gelf templates/bst-avl-join-laws.gelf

build/bst-avl-split.elf: templates/bst-avl-split.gelf templates/bst-avl-split-inorder.gelf

build/bst-avl-union.elf: templates/bst-avl-union.gelf templates/bst-avl-union-lookup.gelf

build/bst-avl-setops.elf: templates/bst-avl-concat.gelf templates/bst-avl-concat-lookup.gelf \
    templates/bst-avl-setops.gelf templates/bst-avl-setops-lookup.gelf

build/bst-avl-algebra.elf: templates/bst-avl-algebra.gelf templates/bst-avl-option-algebra.gelf

build/bst-avl-spine-cost.elf: templates/bst-avl-join-cost.gelf templates/bst-avl-split-cost.gelf

build/bst-avl-cache-join-split.elf: templates/bst-avl-cache-join-split.gelf templates/bst-avl-cache-join-split-laws.gelf

build/bst-avl-ordinal-split.elf: templates/bst-avl-ordinal-split.gelf templates/bst-avl-ordinal-split-laws.gelf \
    templates/bst-avl-ordinal-split-cost.gelf

build/bst-avl-ordinal-slice.elf: templates/bst-avl-ordinal-slice.gelf templates/bst-avl-ordinal-slice-laws.gelf \
    templates/bst-avl-ordinal-slice-cost.gelf

build/bst-avl-splice.elf: templates/bst-avl-cache-concat.gelf templates/bst-avl-splice.gelf

build/bst-avl-reverse.elf: templates/bst-avl-cache-reverse.gelf

build/bst-avl-rotate.elf: templates/bst-avl-cache-rotate.gelf templates/bst-avl-cache-rotate-laws.gelf

build/bst-avl-index-update.elf: templates/bst-avl-index-update.gelf templates/bst-avl-index-update-laws.gelf templates/list-update.gelf

build/bst-avl-range-reverse.elf: templates/bst-avl-range-reverse.gelf templates/bst-avl-range-reverse-inverse.gelf

build/bst-avl-move.elf: templates/bst-avl-move.gelf

build/bst-avl-sequence-map.elf: templates/bst-avl-sequence-map.gelf templates/list-map.gelf

build/bst-avl-sequence-filter.elf: templates/bst-avl-sequence-filter.gelf templates/bst-avl-sequence-filter-laws.gelf templates/list-filter.gelf

build/bst-avl-sequence-zip.elf: templates/bst-avl-sequence-fill.gelf templates/bst-avl-sequence-zip.gelf
build/bst-avl-sequence-fold.elf: templates/bst-avl-sequence-fold.gelf templates/list-fold.gelf
build/bst-avl-sequence-scan.elf: templates/bst-avl-sequence-scan.gelf
build/bst-avl-sequence-merge.elf: templates/bst-avl-sequence-merge.gelf templates/stable-sort.gelf templates/sort-cost.gelf templates/merge-sort.gelf templates/sort-stability.gelf
build/bst-avl-sequence-mergesort.elf: templates/bst-avl-sequence-mergesort.gelf templates/merge-sort-recursive.gelf templates/merge-sort-cost.gelf
build/bst-avl-adaptive-sort.elf: templates/bst-avl-adaptive-sort.gelf
build/bst-avl-desc-fast.elf: templates/bst-avl-desc-fast.gelf
build/bst-avl-natural-runs.elf: templates/bst-avl-natural-runs.gelf templates/natural-merge-runs.gelf templates/natural-descending-runs.gelf \
    templates/merge-sort-stability.gelf templates/natural-merge-passes.gelf templates/natural-merge-sort.gelf templates/natural-merge-stability.gelf \
    templates/natural-merge-cost.gelf templates/natural-descending-reverse.gelf templates/natural-descending-normalize.gelf templates/natural-descending-sort.gelf
build/bst-avl-natural-sort.elf: templates/bst-avl-natural-sort.gelf templates/bst-avl-natural-sort-execution.gelf
build/bst-avl-natural-work.elf: templates/bst-avl-natural-work.gelf
build/bst-avl-natural-work-bound.elf: templates/bst-avl-natural-work-bound.gelf
build/bst-avl-linear-rebuild.elf: templates/bst-avl-linear-rebuild.gelf templates/tree-balanced.gelf templates/tree-balanced-height.gelf
build/bst-avl-linear-natural-sort.elf: templates/bst-avl-linear-natural-adapter.gelf templates/bst-avl-natural-sort-execution.gelf templates/bst-avl-linear-natural-work.gelf
build/bst-avl-linear-cursor-cost.elf: templates/bst-avl-linear-cursor-cost.gelf
build/bst-avl-cursor-split-bound.elf: templates/bst-avl-cursor-split-bound.gelf
build/bst-avl-cursor-perfect-form.elf: templates/bst-avl-cursor-perfect-form.gelf
build/bst-avl-expanded-natural-cost.elf: templates/bst-avl-expanded-natural-cost.gelf

build/tree-structural.elf: templates/tree.gelf templates/tree-measures.gelf templates/tree-traversal.gelf templates/tree-traversal-laws.gelf

build/tree-folds.elf: templates/tree-fold.gelf templates/tree-fold-mirror.gelf templates/tree-fold-fusion.gelf

build/collections.elf: templates/vec.gelf templates/vec-fin.gelf templates/tree.gelf

build/vector-slices.elf: templates/vec-slice.gelf templates/vec-pointwise.gelf
build/vector-gather.elf: templates/vec-gather.gelf
build/vector-permutations.elf: templates/vec-permute.gelf

build/vector-enumeration.elf: templates/pair.gelf templates/list.gelf templates/list-structural.gelf \
    templates/list-map.gelf templates/vec-enumerate.gelf templates/vec-enumerate-list.gelf

build/algebra.elf: \
    templates/monoid.gelf templates/group.gelf templates/ring.gelf \
    templates/field.gelf templates/lattice.gelf templates/lattice-duality.gelf \
    templates/lattice-distributivity.gelf templates/pair.gelf templates/lattice-product.gelf

build/rational-field.elf: templates/setoid-field.gelf

build/sorting.elf: templates/list.gelf templates/stable-sort.gelf templates/sort-stability.gelf templates/sort-cost.gelf
build/merge-sort.elf: templates/merge-sort.gelf templates/merge-sort-stability.gelf templates/merge-sort-recursive.gelf templates/merge-sort-cost.gelf
build/natural-merge-sort.elf: templates/natural-merge-runs.gelf templates/natural-merge-passes.gelf templates/natural-merge-sort.gelf templates/natural-merge-stability.gelf templates/natural-merge-cost.gelf
build/natural-descending-sort.elf: templates/natural-descending-reverse.gelf templates/natural-descending-runs.gelf templates/natural-descending-normalize.gelf templates/natural-descending-sort.gelf

build/polynomials.elf build/polynomials-rational.elf: \
    templates/polynomial.gelf templates/polynomial-gcd.gelf templates/polynomial-symbolic.gelf templates/polynomial-evaluation.gelf \
    templates/polynomial-evaluation-sound.gelf templates/polynomial-factor.gelf \
    templates/polynomial-deflate.gelf templates/polynomial-root-count.gelf \
    templates/polynomial-coefficient-compare.gelf \
    templates/polynomial-interpolation-arithmetic.gelf templates/polynomial-lagrange-cardinal.gelf \
    templates/polynomial-lagrange-interpolate.gelf templates/polynomial-lagrange-unique.gelf \
    templates/polynomial-identity-test.gelf \
    templates/polynomial-evaluation-isomorphism.gelf templates/polynomial-evaluation-product.gelf templates/polynomial-node-modulus.gelf templates/polynomial-modular-product.gelf templates/polynomial-evaluation-constants.gelf \
    templates/field-exponent-root-bound.gelf templates/field-exponent-generator.gelf \
    templates/field-power-laws.gelf templates/field-primitive-window.gelf templates/field-multiplicative-order.gelf \
    templates/field-order-coprime.gelf templates/field-order-divisor.gelf templates/field-least-exponent.gelf templates/field-finite-subgroup.gelf templates/field-subgroup-exponent.gelf templates/field-subgroup-pigeonhole.gelf \
    templates/field-subgroup-cardinality.gelf \
    templates/gaussian.gelf templates/gaussian-symbolic.gelf templates/gaussian-solve.gelf

test-gelf: build/gelf
	sh scripts/test-gelf.sh "$(CURDIR)/build/gelf"

check: test-gelf $(GELF_SIGNATURES)
	sh scripts/check-twelf.sh "$(TWELF_SERVER)" sources.cfg

build/finite-lagrange.elf: templates/finite-coset.gelf templates/finite-classes.gelf \
    templates/finite-action-fiber.gelf templates/finite-orbit-action.gelf \
    templates/finite-orbit-stabilizer.gelf templates/action-incidence.gelf \
    templates/action-orbit-classes.gelf templates/finite-variable-classes.gelf templates/burnside.gelf \
    templates/action-runtime-fiber.gelf templates/action-fiber-bijection.gelf \
    templates/action-orbit-cardinality.gelf templates/action-burnside.gelf

build/necklace-polya.elf: templates/finite-coset.gelf templates/action-incidence.gelf \
    templates/action-orbit-classes.gelf templates/finite-variable-classes.gelf \
    templates/burnside.gelf templates/action-runtime-fiber.gelf \
    templates/action-fiber-bijection.gelf templates/action-orbit-cardinality.gelf \
    templates/action-burnside.gelf


build/galois.elf: templates/galois-connection.gelf templates/galois-bounds.gelf

build/natural-lists.elf: templates/list.gelf templates/list-structural.gelf \
    templates/list-membership.gelf templates/list-membership-decision.gelf templates/list-permutation.gelf

build/finite-iteration.elf: templates/finite-iteration.gelf

build/tree-balanced.elf: templates/tree-traversal.gelf templates/tree-balanced.gelf \
    templates/tree-balanced-height.gelf

build/automata-nerode.elf: templates/nerode.gelf

build/group-cauchy.elf: templates/group-cauchy-tuples.gelf templates/group-cauchy-tuple-rank.gelf templates/group-cauchy-order.gelf

build/group-cauchy-action.elf: templates/group-cauchy-action.gelf templates/group-cauchy-identity.gelf templates/group-cauchy-extract.gelf

build/group-cauchy-theorem.elf: templates/group-cauchy-theorem.gelf templates/group-cauchy-extract.gelf

build/group-conjugation.elf: templates/group-conjugation.gelf templates/action-orbit-classes.gelf \
    templates/finite-variable-classes.gelf templates/action-incidence.gelf templates/action-runtime-fiber.gelf \
    templates/action-fiber-bijection.gelf templates/action-orbit-cardinality.gelf \
    templates/group-conjugation-center.gelf templates/group-class-equation.gelf

build/group-subset-action.elf: templates/group-subset-action.gelf templates/group-subset-stabilizer.gelf \
    templates/group-subset-stabilizer-bound.gelf templates/group-subset-coded-action.gelf \
    templates/group-subset-orbits.gelf templates/group-subset-partition.gelf templates/group-sylow-prime-free-orbit.gelf

build/group-subset-orbit.elf: templates/finite-runtime-classes.gelf templates/group-subset-translation-fibers.gelf \
    templates/group-subset-orbit-list.gelf

build/group-sylow.elf: templates/group-sylow.gelf templates/group-mask-orbit-code.gelf

build/group-prime-cyclic.elf: templates/group-prime-cyclic.gelf

build/group-central-cyclic.elf: templates/group-central-cyclic.gelf

build/group-central-quotient.elf: templates/group-central-quotient.gelf

build/group-prime-square.elf: templates/group-prime-square.gelf

build/group-power-subgroup.elf: templates/group-power-subgroup.gelf

build/group-exact-order.elf: templates/group-exact-order.gelf

build/group-central-order-p.elf: templates/group-central-order-p.gelf

build/group-runtime-quotient.elf: templates/group-runtime-quotient-congruence.gelf \
    templates/finite-runtime-variable-transversal.gelf templates/group-runtime-quotient.gelf \
    templates/group-runtime-quotient-laws.gelf templates/group-runtime-quotient-bounded.gelf \
    templates/group-runtime-quotient-center.gelf

build/group-runtime-algebra.elf: templates/group-runtime-algebra-quotient-table.gelf \
    templates/group-runtime-algebra-quotient-laws.gelf templates/group-runtime-algebra-quotient.gelf \
    templates/group-runtime-algebra-p-step.gelf

build/runtime-group-center-count.elf: templates/finite-runtime-variable-classes.gelf
build/runtime-frattini-cosets.elf: templates/finite-runtime-variable-classes.gelf templates/finite-runtime-variable-transversal.gelf

build/runtime-group-cyclic-count.elf: templates/finite-runtime-variable-classes.gelf \
    templates/finite-runtime-variable-transversal.gelf

build/runtime-group-cyclic-algebra.elf: templates/group-runtime-quotient-bounded.gelf \
    templates/group-runtime-algebra-quotient-table.gelf templates/group-runtime-algebra-quotient-laws.gelf \
    templates/group-runtime-algebra-quotient.gelf

build/sylow-fixed-coset.elf: templates/sylow-fixed-coset.gelf templates/sylow-coset-space.gelf templates/sylow-conjugacy.gelf

build/sylow-containment.elf: templates/sylow-subgroup-mask.gelf templates/sylow-stabilizer-subgroup.gelf templates/sylow-containment.gelf

build/sylow-runtime-lagrange.elf: templates/sylow-runtime-lagrange-classes.gelf \
    templates/finite-runtime-variable-classes.gelf templates/sylow-runtime-lagrange.gelf

build/sylow-p-fixed.elf: templates/sylow-runtime-subgroup.gelf templates/sylow-restricted-fibers.gelf \
    templates/finite-runtime-variable-classes.gelf templates/sylow-coset-orbits.gelf \
    templates/sylow-fiber-labels.gelf templates/sylow-p-fixed-point.gelf

build/sylow-normalizer.elf: templates/group-conjugate-masks.gelf templates/group-subset-action.gelf \
    templates/group-subset-stabilizer.gelf templates/sylow-stabilizer-subgroup.gelf \
    templates/sylow-normalizer.gelf templates/group-subset-translation-fibers.gelf \
    templates/finite-runtime-classes.gelf templates/group-subset-orbit-list.gelf

build/sylow-subgroup-product.elf: templates/sylow-product-algebra.gelf \
    templates/sylow-product-enumeration.gelf templates/sylow-product-cardinality.gelf templates/sylow-product-maximal.gelf

build/sylow-normalizer-product.elf: templates/sylow-normalizer-product.gelf

build/sylow-count.elf: templates/sylow-count.gelf templates/sylow-conjugate-subgroup.gelf

build/sylow-congruence.elf: templates/group-mask-orbit-code.gelf templates/group-subset-coded-action.gelf \
    templates/group-conjugate-orbit-closed.gelf templates/sylow-restricted-fibers.gelf \
    templates/finite-runtime-variable-classes.gelf templates/sylow-fiber-labels.gelf \
    templates/sylow-coset-orbits.gelf templates/sylow-p-fixed-point.gelf templates/sylow-count-congruence.gelf

build/necklace-binary-geometry.elf build/necklace-alphabet-geometry.elf: templates/cyclic-word-geometry.gelf

build/necklace-binary-orbits.elf build/necklace-alphabet-orbits.elf: templates/cyclic-action-orbits.gelf

build/necklace-binary-burnside.elf build/necklace-alphabet-burnside.elf: templates/cyclic-action-burnside.gelf

build/necklace-alphabet-incidence.elf build/necklace-content-incidence.elf: templates/cyclic-ranked-fixed-incidence.gelf

build/necklace-content-orbits.elf: templates/cyclic-action-orbits.gelf

build/necklace-content-burnside.elf: templates/cyclic-action-burnside.gelf
