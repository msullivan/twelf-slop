# Minimizing binary deterministic finite automata

`dm-minimize` takes a finite binary DFA and produces a DFA together with
a `dm-quotient` certificate. Twelf checks the compiler and the theorems
below for closed inputs with `%worlds ()` and `%total`. The input can have
unreachable states.

## Compiler and guarantees

1. Test each input state for reachability from the initial state. The
   search follows the diagonal of the input DFA's product graph.
   `dm-reach` produces an access word or a failed search certificate.
   `dm-unreachable-sound` refutes any purported access word for a state
   with a failed search certificate.
2. Scan the finite state indices. Discard unreachable states. For each
   reachable state, look for a retained representative that accepts the
   same suffixes. Keep the state if every retained representative has
   a distinguishing word. `dm-scan-cover` maps every reachable input
   state to a representative with the same residual language.
   `dm-match-unique` proves that two representatives with that property
   occupy the same quotient index.
3. Emit one row per representative. Copy its acceptance bit and redirect
   each transition to a representative for the residual language of the
   successor. Choose the initial index by applying the same lookup to
   the source initial state. The quotient certificate includes the table
   construction and the initial-state match.

`dm-residual` gives same-bit acceptance derivations for any suffix run
from a representative and its quotient state. `dm-language` proves that
any acceptance derivations of the original and minimized DFA on the same
word give equal bits. `dm-equivalent` also constructs the equivalence
certificate used by the existing decision procedure.

`dm-distinguishable` returns a disagreement word for any two distinct
quotient indices. `dm-accessible` returns an access word for any quotient
index. The representative's original access word must reach that index
in the compiled DFA. A different endpoint would have a distinguishing
suffix, which would contradict language preservation on the access word
followed by that suffix.

`dm-minimal` takes the quotient certificate and an equivalence
certificate between the source and any other binary DFA. It proves that
the quotient's state count is at most the other DFA's state count. The
proof runs each representative's access word on the other DFA, giving
a finite map into its state space. If two access words reached the same
state there, running a distinguishing suffix would contradict language
equivalence. The certified finite injection yields the cardinality bound.

## Verification and load order

Load the [binary DFA equivalence signatures](automata-equivalence.md)
through the decision procedure, plus [the finite map development](../math/pigeonhole.elf)
and [its injection theorems](../math/pigeonhole-injections.elf). Then load
these signatures in order.

1. [Reachability](../computability/automata-min-reach.elf)
2. [Representatives](../computability/automata-min-reps.elf)
3. [Selection and coverage](../computability/automata-min-select.elf)
4. [Table compilation](../computability/automata-min-compile.elf)
5. [Language preservation](../computability/automata-min-language.elf)
6. [Distinguishability and accessibility](../computability/automata-min-separate.elf)
7. [Minimal state bound](../computability/automata-min-bound.elf)
8. [Executable example](../computability/automata-min-examples.elf)

The query minimizes the singleton accepting DFA and checks accessibility,
an equivalence certificate, and the singleton cardinality bound. The
algorithm uses the existing proof-producing product searches. Failed
searches in graphs with cycles can use substantial memory even on small
inputs.
