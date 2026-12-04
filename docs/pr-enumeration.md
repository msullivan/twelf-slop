# Enumerating semidecidable sets of naturals

[Finite-stage enumeration](../computability/pr-enumeration.elf)
treats a unary partial-recursive program as recognizing an input
exactly when some evaluation terminates. The stage program is
primitive-recursive. It reads a pair consisting of an input and a
witness for the normal-form test of the recognizer. A stage returns
zero for no emission, or (x+1) to emit (x).

The forward theorem constructs a stage from every terminating
recognizer derivation. The back theorem supplies a recognizer
derivation for every positive stage result on the input encoded
by that result. Thus the range of emitted numbers is exactly the
recognized set. A set of numeric program codes fits the same
interface, without a requirement that every input code be valid.

Load `computability/pr-enumeration.elf` after
`computability/pr-normal-form.elf`. The checked theorems use
the empty LF context.

[The reverse construction](../computability/pr-enumeration-recognize.elf)
applies to any primitive-recursive optional stage program. Its
recognizer searches for the first stage that returns (x+1).
The forward theorem proves that an emitted number is recognized.
The back theorem extracts a genuine emission at the stage that the
recognizer returns.

The dedicated empty-set theorems apply when every recognizer
evaluation can be refuted, including for the everywhere-undefined
program. Every constructed stage then evaluates to zero, with no
dummy member emitted. Load `pr-enumeration-recognize.elf` after
`pr-enumeration.elf`.

## Cumulative finite lists

[Prefix collection](../computability/pr-enumeration-prefix.elf)
collects all emissions at stages strictly below a bound into a
finite list. The object-language collection program is primitive-
recursive and returns a numeric list code. Duplicates may occur
and the last emission appears first.

[Exact cumulative range](../computability/pr-enumeration-range.elf)
proves that any recognized input occurs in one of the returned
lists, and any member of the decoded output at any bound is
recognized. List-code injectivity makes the latter theorem
independent of the choice of decoding witness. For an empty
recognized set, the collector returns the empty list code at
every finite bound, including zero.

Load `pr-enumeration-prefix.elf` and `pr-enumeration-range.elf`
after `pr-enumeration-recognize.elf`.

## Ordinary total range when a member is known

[The inhabited case](../computability/pr-enumeration-inhabited.elf)
takes a terminating recognizer application as evidence of one
member. It fills every zero stage with that member. The resulting
ordinary unary primitive-recursive function has exactly the
recognized set as its range. Conversely, the range of any unary
primitive-recursive function has a recognizer obtained by marking
each output as an emission and searching the stages.

The inhabitation premise explains the distinction from the optional
and finite-list approaches. An ordinary total function on naturals
has an output at zero, so it cannot enumerate the empty set. Load
`pr-enumeration-inhabited.elf` after `pr-enumeration-range.elf`.
