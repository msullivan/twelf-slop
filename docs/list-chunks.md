# Fixed-width list chunks

`templates/list-chunks.gelf` partitions a closed list into consecutive
blocks of positive width `W`. The builder takes the predecessor of
`W` as its natural-number argument, so a zero-width request is absent
from its input type. The traversal consumes one source element at
each recursive step and produces no empty blocks.

`list-chunks-flatten-EL` gives a flattening witness with the exact
original list. `list-chunks-sizes-EL` certifies that all nonfinal
blocks have width `W` and that the final block, when present, has
length between one and `W`. `list-chunks-length-EL` gives the exact
source length `B*W + F`, where `B` counts the nonfinal blocks and
`F` is the final block length. The empty case uses `B = F = 0`.

The indexed laws in `templates/list-chunks-index.gelf` use zero-based
positions. A lookup at local index `K` in block `B` gives a source
lookup at `B*W + K`, with `K < W`. Conversely, every successful source
lookup gives its corresponding block and local lookup and the same
arithmetic witnesses. The final block's actual length still governs
which of its local indices exist.

The bit queries test width-two chunking of `[0,1,0,1,0]`, giving
`[[0,1],[0,1],[0]]`. They check the coordinates of the second full
block and the short final block, an out-of-range lookup in the final
block, width-one singleton blocks, and empty input. The generated
`build/list-chunks.elf` follows the indexed flattening signature.
