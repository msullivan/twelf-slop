# Binary necklaces

The coloring type in `math/necklace-word.elf` indexes each binary word by
its length. Position lookup is total at every in-bounds index and determines
a unique bit.

`math/necklace-rotation.elf` defines rotation by offset `k` for words of
positive length `n`. The bit at output position `i` comes from input
position ((i+k) mod n). Twelf checks that every offset gives a rotation,
that the result is unique, and that each output bit has the specified source.

`math/necklace-rotation-laws.elf` proves identity at offset zero, composition
by modular addition, equality for congruent offsets, and inversion at the
additive inverse of a canonical offset. The modular operations here work
for arbitrary positive `n`.

`math/necklace-color-count.elf` counts indexed binary words before
identifying rotations. The count starts at one for the empty word and
doubles with each added position. Ranking and unranking give a bijection
between words of each length and the natural indices below that count.

`math/necklace-uniform.elf` proves that a positive-length coloring
fixed by the one-position rotation has the same bit at every position.
Conversely, every uniform coloring is fixed by every rotation.
