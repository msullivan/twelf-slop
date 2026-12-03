# Signed XOR-SAT

An XOR system is a finite list of parity constraints over a fixed
number of Boolean variables. Each constraint has an ordered list
of signed literals and a target field bit. The literal list uses
the ordinary SAT clause representation, with an XOR interpretation.
The empty XOR has value zero.

`xor-compile-build` constructs one augmented (F_2) row per
constraint. A variable's coefficient is the parity of its number
of occurrences, regardless of polarity. Every negative occurrence
also flips the constant offset. Thus `p ⊕ p` cancels completely
and `p ⊕ ¬p` has constant value one. The final column contains
the polarity offset plus the target.

`xor-system-forward` proves that any ordinary satisfying assignment
solves the compiled homogeneous matrix with final coordinate one.
`xor-system-backward` proves that every such augmented solution
satisfies the original literal constraints.

`xor-affine-solve` runs the existing Gaussian forward eliminator.
The final column represents the constant coordinate.

- If that column is free, back substitution sets it to one and
  sets any other free coordinates to zero. Every pivot then has
  a unique value in (F_2).
- If that column is a pivot, its row requires the final coordinate
  to be zero. The reduction certificate transports this conflict
  to every proposed affine solution of the input matrix.

`xor-solve` returns a satisfying ordinary assignment or a
refutation of the signed XOR system. `xor-refutation-sound`
turns any proposed model of a refuted system into an ordinary
`sat-contradiction`.

## Load order

Load the signatures below from `logic/` after
`math/gaussian-f2.elf` and `logic/sat-verifier.elf`.

1. `sat-xor-affine.elf`
2. `sat-xor-compile.elf`
3. `sat-xor-linear-correct.elf`
4. `sat-xor-equivalence.elf`
5. `sat-xor-solve.elf`
6. `sat-xor-examples.elf`

The examples check equal and opposite repeated literals, a signed
two-variable system with an exact solution, two individually
consistent rows whose combination is inconsistent, and both
possible target bits for empty parity at arity zero.
