# Observable acceptance for the binary verifier

The native binary verifier runs on a data tape and a choice tape. A successful
end-of-certificate check stops at state 1 with a blank under the choice head.
The observable variant prepends a marker tape. It starts with the isolated
blank cell `bn-marker-blank`. Ordinary steps leave it blank and perform the
same actions on the data and choice tapes. A successful check changes it to
the isolated one cell `bn-marker-one`, leaves the other tapes exactly as they
were, and goes to state 0, which stops. The conditions refer to the complete
tapes, including both stacks and head symbols.

The construction and tick theorem are in
`computability/binary-nondeterministic-marker.elf`. Load it after the
native binary verifier and multitape determinism.

- `bn-observable-native-build` constructs the original and marked tables from
  any binary machine and designated accepting address.
- `bn-marker-step` classifies each tick from a blank marker. An ordinary move
  yields the same successor state and ordinary tapes. A stop either remains
  a stop or writes the acceptance marker in the successful check.

Load `computability/binary-nondeterministic-marker-runs.elf` next. It also
uses the tick constructor from `multitape-marked-correct.elf` and the move
count from `multitape-cost-footprint.elf`.

- `bn-marker-forward` lifts any counted native halt. `bm-exit` certifies that
  the marked halt has the same ordinary tapes and that its move count is
  unchanged for rejection and one higher for acceptance.
- `bn-marker-reflect` reconstructs a counted native halt from any counted
  marked halt that started with the blank marker. Its exit certificate gives
  the converse: observing the isolated one means the native halt was at
  state 1 with a blank choice head, with exactly one fewer move.
- `bn-marker-accept-reflect` exposes the accepting case directly when the
  observed final first tape is the isolated one.

The classification applies from any starting state. For the usual verifier
launch, initialize the original two lanes as in the native certificate
interface and use the same shifted entry state. The checked marker is on the
first lane, followed by data and choice. Final observations can therefore be
made from the tape vector alone. The added cost counts moving multitape
steps, with the final stopping tick excluded by `mc-halt-moves`.
