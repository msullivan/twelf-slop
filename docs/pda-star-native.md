# Native pushdown Kleene star

`pns-star-build` compiles the Kleene star of any finite native binary
pushdown automaton in [pda.elf](../computability/pda.elf). The resulting
machine stays in the same model, with a designated final control and empty
stack acceptance.

From its boot control the machine can pop its marker and finish, or quietly
start a factor. Starting a factor installs the original initial stack symbol
above the marker, with an additional marker-only entry when the source
permits an empty stack. The original rules operate on the renamed stack
symbols above the marker. At the original final control, with just the
marker exposed, a quiet reset returns to boot. This marks a factor boundary
even when the factor consumes no symbols.

The compiler uses the ordinary-row embedding from native PDA union and the
entry gate from native PDA concatenation. It uses one additional unused
control to instantiate the union embedding and adds only the shared bottom
marker to the stack alphabet.

- `pns-factors` records an ordered list of factor words, one source accepting
  run for each factor, and the append witnesses that recover the full word.
- `pns-language-forward` produces a compiled accepting run from any such
  list and its witnesses.
- `pns-language-reflect` recovers a factor list, corresponding source
  runs, and append witnesses from a compiled accepting run. The empty list
  corresponds to a direct stop. Every reset in the run completes one factor.
  The proof recurses on native run evidence, so resets that consume no
  symbols still decrease the induction measure.

Load the files below in order after native PDA concatenation.

1. [pda-star-native.elf](../computability/pda-star-native.elf)
2. [pda-star-native-forward.elf](../computability/pda-star-native-forward.elf)
3. [pda-star-native-origins.elf](../computability/pda-star-native-origins.elf)
4. [pda-star-native-back.elf](../computability/pda-star-native-back.elf)
5. [pda-star-native-examples.elf](../computability/pda-star-native-examples.elf)

The closed query uses a source accepting `{ε, 1}`. It compiles and reflects
the factor lists `[]`, `[ε, ε]`, and `[1, ε, 1]`, checking that the two
different ways of consuming the empty word retain their own factor lists.
