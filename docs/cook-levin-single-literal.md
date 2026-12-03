# Cook–Levin on one ternary tape

The checked single-tape reduction starts on the literal binary source word.
On halting, its head scans the first bit of the standalone packed SAT
instance, or a blank for an empty output. The bits occupy consecutive
cells, and every cell outside the packed word is blank. The tape
representation can retain explicit blank padding.

In `computability/cook-levin-single-literal-reducer.elf`,
`cl-single-literal-reducer-build` fixes the single-tape table and its time
polynomial from the source verifier, designated accepting exit, and
certificate and time policies. The table and polynomial are chosen before
any word is supplied. `cl-single-literal-reducer-word` produces a halting
run for every binary word, an ordinary output tape, and a proof that the
native tick count fits that polynomial at the input length.
`cl-single-literal-forward` and `cl-single-literal-back` relate the
language of the original literal words to native SAT acceptance of the
actual packed output.

## Native execution

The first phase simulates the fixed multitape reduction and leaves its
complete marked configuration. The second enters the marked output
segment at zero-based lane thirteen and stops at its encoded terminal
blank. The underlying `cls-run` theorem still returns the encoded simulator
halt tape. The ordinary-output theorem adds the selector and
compactor and exposes the literal tape at the final halt.

The last phase runs the fixed ternary table
`cl-single-compact-table`. It erases the suffix from the terminal block
and plants a one-bit sentinel. Reading the selected one-hot blocks from
right to left, it erases each block and prepends its decoded bit to the
literal output next to the sentinel. It then erases the remaining encoded
prefix, removes the sentinel, and rewinds to the output. The standalone
`cl-single-compact-run` theorem returns the ordinary tape and the
component costs for this actual execution.

Both handoffs preserve the full tape representation and are justified by
the explicit right neighbor inside the current one-hot block.
`pt-three-phase-run` counts the three component executions plus four
native ticks for linking and the selector entry wrapper.

## Time bound

Let `C` bound the marked word length, `S = 14(C+2)` bound the native
encoded span, and `G = 14S` bound the final blank gap. The marked-word
ceiling is the source's initial multitape footprint plus its native
fuel times the number of tapes, plus one separator per tape and a
sentinel.

`cl-single-compact-budget` bounds the terminal preparation by
`2S+1`, the reverse copy by `S(2G+18)`, and the literal cleanup by
`4S+G+6`. These bounds include the actual decoded bit transfers and
the final stop. The compiler substitutes the marked-cell polynomial
into these expressions, and adds the checked simulation and selector
polynomials and the four linking ticks.

## Bounded certificates

The bounded-certificate entry point is
`cn-single-literal-reducer-build` in
`computability/cook-levin-single-bounded-reducer.elf`.
It first normalizes variable-length certificates to an exact padded
length and compiles the resulting verifier. The original certificate may
have any length up to the polynomial limit.
`cn-single-literal-reducer-word` gives the actual output for a literal
input. `cn-single-literal-forward` and `cn-single-literal-back`
state correctness for the original verifier and policies.

## Two-symbol tape interface

The binary model has exactly two tape symbols, and zero is also the
blank. The physical word format uses `01` for a logical zero and
`10` for a logical one. After the last data pair the tape reads zeros,
so `00` terminates the word. The head starts at the first bit of the
first pair, and data appear in consecutive pairs. This format keeps
logical trailing zeroes distinguishable from the blank suffix.

`computability/cook-levin-binary-word.elf` checks canonical launches
for every literal source word and interprets a block-aligned encoded
halt tape as the exact packed SAT word. Its uniqueness theorem
identifies any two logical readings of the same physical tape.
`computability/cook-levin-binary-clock.elf` scales the checked source
time polynomial by four using the binary tick bound.

The canonical physical input explicitly represents two cells per
logical bit plus two zero terminator cells. The frame-size theorem
checks this exact count without adding exterior padding. The same
time polynomial also bounds execution when evaluated at that
physical input length.

`cl-b2-literal-reducer-build` fixes one actual deterministic
two-symbol single-tape table and its polynomial.
`cl-b2-literal-reducer-word` proves execution from the canonical
binary frame and obtains the same packed SAT instance at the
block-aligned binary halt. `cl-b2-literal-result-output` exposes
the physical start and halt configurations, the actual binary
run and tick count, and its bound at the measured physical input
length. Each ternary move takes four physical binary ticks.
An explicit ternary halt takes three binary ticks and an absent
row takes one, keeping the scaled polynomial valid.

The forward and backward language theorems relate SAT of the
decoded physical output to acceptance by the original verifier.
`cook-levin-binary-bounded-reducer.elf` also supplies the binary
result for the model with certificates of any length up to the
original bound.
