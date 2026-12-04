# Generic vector maps, zip, and unzip

The templates extend [`vec.gelf`](../templates/vec.gelf) and use its length index and bounded zero-based lookup.

- [`vec-map.gelf`](../templates/vec-map.gelf) lifts a total element relation to a total map between vectors of the same length. Lookup commutes with a given map derivation in both directions. At any valid index, the reflected evidence includes the source lookup, the target lookup, and the actual element map step.
- [`vec-map-identity.gelf`](../templates/vec-map-identity.gelf) takes two checked element laws. A diagonal witness constructs a map from each vector to itself. Element equality for every step proves vector equality for every derivation of that map.
- [`vec-map-compose.gelf`](../templates/vec-map-compose.gelf) takes a checked composition theorem for element derivations. The resulting vector theorem composes two maps with a common intermediate vector into a map of the same length.
- [`vec-zip.gelf`](../templates/vec-zip.gelf) zips vectors of a shared length exactly and unzips a vector of pairs at that same length. Both operations are total. Their derivations are inverse, each operation has unique outputs, and a lookup in the zip is the pair of lookups at the same index in the inputs.

Load `build/vector-combination.elf` after `build/list-combination.elf` and `math/nat.elf`. The generated signature reuses the example bit, flag, and pair types and their bit-to-flag relation. [The instance file](../instances/vector-combination.elf.in) runs seven queries on two-element vectors.
