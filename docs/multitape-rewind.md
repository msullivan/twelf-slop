# Rewind and re-entry on the native marked tape

[The rewind proof](../computability/multitape-marked-rewind.elf)
checks a marked word terminated by an extra separator, with a root
sentinel and explicit exterior blank to its left. `mw-segments-build`
builds a segment for each tape in any tape vector with any given
trailing word. The canonical trailing word is the single terminal
separator.

`mg-rewind-past` walks a traversed prefix backward at one
native state. It reconstructs the exact original right stack
and preserves the entire left context. `mp-rewind-unit` uses that
proof for an assembled rewind block, crosses the root sentinel to
its exterior blank, and returns to the sentinel at the resolved
destination. The path preserves the complete encoded tape.
It also applies to an empty tape vector, where the terminal separator
immediately follows the root.

Load the rewind file after `multitape-marked-transfer.elf`.
