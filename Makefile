MLTON ?= mlton
SML ?= sml
TWELF_SERVER ?= $(shell command -v twelf-server 2>/dev/null || printf "%s/.local/bin/twelf-server" "$$HOME")

.PHONY: all check test-gelf smlnj
all: build/gelf

build:
	mkdir -p $@

build/gelf: gelf/gelf.mlb gelf/gelf.sml gelf/main.sml | build
	$(MLTON) -output $@ gelf/gelf.mlb

smlnj:
	printf '%s\n' 'val ok = CM.make "gelf/sources.cm";' \
	  'val () = OS.Process.exit (if ok then OS.Process.success else OS.Process.failure);' | $(SML)

build/lists.elf: instances/lists.elf.in templates/list.gelf templates/list-map.gelf build/gelf
	build/gelf $< > $@.tmp
	mv $@.tmp $@

build/collections.elf: instances/collections.elf.in templates/vec.gelf templates/tree.gelf build/gelf
	build/gelf $< > $@.tmp
	mv $@.tmp $@

build/algebra.elf: instances/algebra.elf.in build/gelf \
    templates/monoid.gelf templates/group.gelf templates/ring.gelf \
    templates/field.gelf templates/lattice.gelf templates/lattice-duality.gelf \
    templates/lattice-distributivity.gelf templates/pair.gelf templates/lattice-product.gelf
	build/gelf $< > $@.tmp
	mv $@.tmp $@

build/rational-field.elf: instances/rational-field.elf.in templates/setoid-field.gelf build/gelf
	build/gelf $< > $@.tmp
	mv $@.tmp $@

test-gelf: build/gelf
	sh scripts/test-gelf.sh "$(CURDIR)/build/gelf"

check: test-gelf build/lists.elf build/collections.elf build/algebra.elf build/rational-field.elf
	sh scripts/check-twelf.sh "$(TWELF_SERVER)" sources.cfg
