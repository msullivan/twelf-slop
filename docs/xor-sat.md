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

## The full affine solution space

For a consistent reduced system, the fixed final coordinate contributes
no parameter. `xor-free-rank` counts precisely the skipped variable
columns. `xor-model-space-dimension` proves that this free dimension
plus the echelon pivot count equals the original width.

`xor-model-space-build` retains the reduction and the free-column
classification. `xor-model-from-parameters` assigns one supplied bit to
each free variable and reconstructs the pivot values. Conversely,
`xor-model-to-parameters` reads the free coordinates of any satisfying
assignment. The checked assignment and parameter round trips recover
identical values, so the correspondence is a bijection.

`xor-model-count` constructs a finite binary enumeration tree with one
leaf per (d)-bit vector. Every leaf stores a satisfying assignment.
Every satisfying assignment is located by its projected free bits, and
distinct leaf addresses yield distinct assignments. The certificate
counts exactly (2^d) leaves by doubling at every level. The inconsistent
branch returns a refutation. Constructing the full tree is exponential
in (d), and the parameterization can be used independently of the
enumeration.

After the preceding XOR signatures and `math/euclid.elf`, load these
from `logic/` in order:

1. `sat-xor-parameters.elf`
2. `sat-xor-solution-space.elf`
3. `sat-xor-model-space.elf`
4. `sat-xor-enumerate.elf`
5. `sat-xor-parameter-examples.elf`

The final signature checks one free variable with the exact models
`00` and `11`, two free variables and four models, zero free variables
and one model, and an inconsistent system.
