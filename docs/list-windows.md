# Contiguous list windows

The generic finder in `templates/list-window-search.gelf` takes a
closed pattern and source list. It uses a supplied decidable element
equality to test successive suffixes of the source and stops at the
first match. Offsets are zero-based. The prefix test in
`templates/list-window-prefix.gelf` stops at the first unequal pair
or when the source runs out. On success it gives an append witness
for removing the pattern from that suffix.

- `window-find-EL` returns the earliest matching offset or a
  certificate of absence.
- `window-first-at-EL` establishes a contiguous occurrence at the
  returned offset.
- `window-first-earliest-EL` bounds that offset by every other
  occurrence. `window-result-complete-EL` proves that any supplied
  occurrence forces the search result to contain an earliest match.
- `window-absent-conflict-EL` refutes an occurrence at any given
  offset using the absence certificate.

The reconstruction lemmas in `templates/list-window-reconstruction.gelf`
relate an occurrence at offset `I` to a decomposition of the source
as `Prefix ++ Pattern ++ Suffix` with `length Prefix = I`.
Both directions are checked. The surrounding prefix and suffix are
unique at a fixed offset. The exclusive end equals the offset plus
the pattern length, and adding the suffix length gives the source
length. Empty patterns occur at each boundary through the end of the
source, so the finder returns zero for an empty pattern.

The instance in `instances/list-windows.elf.in` checks the earliest
of two overlapping occurrences of `[1,0,1]` in `[0,1,0,1,0,1]`,
its surrounding lists and end index, an absent pattern, and empty
patterns at the start and end. The generated
`build/list-windows.elf` follows `build/list-structural.elf` and
uses the bit equality instance from `build/list-laws.elf`.
