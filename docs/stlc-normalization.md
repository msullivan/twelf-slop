# Call-by-value normalization for STLC

Every closed well-typed term of [the simply typed lambda calculus](../pl/stlc.elf) reaches a value of the same type after finitely many steps. The theorem `stlc-normalize` returns the value, a concrete `stlc-steps` trace, the `stlc-value` derivation, and the final typing.

The trace uses the existing left-to-right call-by-value strategy. It evaluates the operator before the argument, substitutes an argument value at a beta step, and evaluates a conditional's guard before taking the selected branch. Lambda abstractions are final values. The theorem is about termination of this weak strategy. Full reduction under lambdas and unrestricted beta reduction lie outside the statement.

A finite typing context is represented as an LF telescope of typed variables. The theorem `stlc-normalize-instance` gives the same termination and preservation result for any instance made by filling that telescope with closed terms of the declared types. A closing term may itself need evaluation. Within the proof, `sn-fundamental` works in a world in which each free variable stands for a reducible value of its declared type.

## Proof structure and load order

Load `pl/stlc.elf` and `pl/stlc-safety.elf`, then the following files in order.

1. [Trace composition](../pl/stlc-normalization-traces.elf) proves concatenation and lifts traces through the function, argument, and guard positions.
2. [Assertion logic](../pl/stlc-normalization-logic.elf) represents evaluation, valuehood, and equality as atoms of a first-order logic with implication, conjunction, and quantification over expressions. A designated answer atom asks for a terminating evaluation of the fixed root.
3. [Hereditary substitution](../pl/stlc-normalization-cut.elf) proves that applying an implication proof preserves normality. Substitution descends through a proof. A newly exposed application of an introduced implication uses a smaller formula shape.
4. [Reducibility](../pl/stlc-normalization-reducibility.elf) defines related values by recursion on types. A related Boolean supplies the corresponding equality to one of two continuations. A related function takes any related value to a related application. A related computation can pass its evaluation witness and related final value to any continuation that establishes the root answer. This uses a fixed answer proposition for the whole proof.
5. [Fundamental theorem](../pl/stlc-normalization-fundamental.elf) proves reducibility of well-typed expressions by induction on typing. A lambda adds a related-value assumption for its argument. Application composes the evaluations of operator, argument, and function body. A conditional uses the guard's Boolean witness to compose the selected branch's evaluation.
6. [Normalization](../pl/stlc-normalization.elf) extracts concrete traces from closed atomic proofs. The root continuation takes the evaluation witness as the answer. Type preservation supplies the final typing. The same file proves the closing-substitution corollary.
7. [Examples](../pl/stlc-normalization-examples.elf) query the normalizer on a higher-order closed application and on a two-variable term after a closing substitution. In both queries, the expected result is `false`.

The use of an auxiliary assertion logic follows the judgmental approach to logical relations. Here the assertion logic is first-order, and Twelf checks its hereditary substitution and the extraction of concrete CBV traces. [Schürmann and Sarnat, *Towards a Judgmental Reconstruction of Logical Relation Proofs*](https://citeseerx.ist.psu.edu/document?doi=68a01669bb7f7a45d32e6fa04d359362b05b7b7d&repid=rep1&type=pdf)
