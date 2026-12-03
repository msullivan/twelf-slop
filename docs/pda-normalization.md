# Normalizing push lengths and final-state acceptance

`pl-machine` is a finite nondeterministic binary PDA. A step pops one stack symbol, reads a bit or takes a quiet step, and pushes any finite replacement word. A run accepts when the entire word has been consumed and the control is marked accepting. It may leave an arbitrary stack. The model starts with a singleton stack and requires an exposed top symbol for each transition.

`pl-normalize-build` constructs a machine in the existing [native PDA model](pda-cfg.md), whose rules replace one symbol by at most two and whose acceptance uses an empty stack at one designated final control. `pl-normalize-preserve` translates an original acceptance into a native acceptance on the same binary word. `pl-normalize-reflect` gives the converse.

## Arbitrary pushes

The intermediate `pm-machine` has the native bound of two pushed symbols but accepts by a marked final control. Its stack symbols are codes for nonempty **segments** of the original stack. The compiler collects every nonempty suffix of each finite replacement word, and it adds the initial singleton as its first catalog entry. Every segment tail is either empty or can be represented by another catalog entry.

When the source pops the first symbol of a segment, the native machine replaces the segment with up to two codes, one for the pushed word and one for the remainder of that segment. It omits an empty code in either position. The controls and read or quiet label are preserved. Each intermediate step therefore corresponds to one original transition. `pl-run-forward` and `pl-run-back` give exact runs in both directions and prove that concatenating the native segments recovers the original stack.

## Final-state acceptance

`pm-normalize-build` adds a bottom marker plus distinct bootstrap and drain controls. The bootstrap takes one quiet step and puts the source singleton above the marker. The simulation shifts all original controls and stack symbols and preserves their transitions. At any marked source control the machine may enter drain. Drain pops all remaining symbols, including the marker, and cannot read input. Hence a successful native drain begins after all input has already been consumed. `pm-language-preserve` and `pm-language-reflect` prove this correspondence in both directions.

## Files in load order

- `pda-final-state.elf`, `pda-final-state-controls.elf`, `pda-final-state-compile.elf`, `pda-final-state-occurrences.elf`, `pda-final-state-ends.elf`, `pda-final-state-lookup.elf`, `pda-final-state-stack.elf`, `pda-final-state-forward.elf`, `pda-final-state-origins.elf`, and `pda-final-state-back.elf` define final-control acceptance and certify its normalization. Load these after `pda-realtime-native-complement.elf`.
- `pda-long-push.elf`, `pda-long-push-catalog.elf`, `pda-long-push-collect.elf`, `pda-long-push-compile.elf`, `pda-long-push-occurrences.elf`, `pda-long-push-stack.elf`, `pda-long-push-runs.elf`, and `pda-long-push-normalization.elf` normalize arbitrary pushes and compose the two normalizations.
- `pda-long-push-examples.elf` checks a round trip on `001`. Two consecutive three-symbol pushes exercise both the pushed segment and the old segment tail. The original accepts with four symbols left, and the native proof drains their encoding.
