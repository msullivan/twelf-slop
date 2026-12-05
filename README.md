# Hugely Slopped Twelf formalizations

## HUMAN PART

I don't know why I did this. It is useful to no-one.

I had an expiring chatgpt subscription and felt some desire to use a
lot of tokens, so decided to have codex go 6.2 Sol go formalize a
bunch of discrete math in Twelf. It was Sol instead of Astra basically
by accident.

First I had it build a generics facility (gelf) based on just
substituting in constant names, so that we can have generic lists and
stuff. It doesn't seem to have remembered to use those lists consistently
everywhere it needed lists though.

Then I had it start with arithmetic, some theory about primes, simple
algebraic structures, data structures, and basic computability stuff
(lambda calculus -> partial recursion -> some kind of weird register
machines -> multi-tape turing machine -> single tape turing
machine). I gave some pointers on how I wanted the computability
equivalences done but mostly just let it do its thing. Then I pointed
it at some basic complexity theory, including the Cook–Levin theorem.

There were a few other theorems I asked for but then I set up a
recurring loop to remind it to keep dispatching tasks to its subagents
and to keep its queue of math to do full by thinking of stuff to
prove.

TODO: Make the robot organize and explain what it has done better, I guess.

I haven't, of course, actually personally checked that its theorems are stated correctly. It would be a little surprising if at least one wasn't wrong!

Everything below this is is AI written.

---

[Main results](#what-twelf-checks) · [Build and check](#build-and-check) ·
[Documentation index](docs/results.md) · [Formalization backlog](#formalization-backlog)

## What Twelf checks

The project formalizes discrete mathematics, computability, and programming
languages in Twelf. For a theorem marked `%total`, Twelf checks that the
proof relation produces the stated result for every input allowed by its
mode and LF context. The topic notes give exact hypotheses, encodings, and
theorem names. [Development practices](docs/AGENTS.md)

### Complexity and computability

- **Cook–Levin.** Packed CNF-SAT is NP-complete for the machine and input
  encodings used here. The NP-hardness construction fixes a deterministic
  single-tape reducer before seeing the input. It runs in polynomial time
  on the source machine's framed binary input and outputs a packed CNF
  formula whose satisfying assignments are in bijection with the source's
  accepting branch words within the given polynomial move bound. A fixed
  two-tape verifier establishes SAT in NP by checking one assignment bit
  per declared variable. For a packed input of length `n`, the certificate
  bound is `n` bits and the clock is `4n + 2` ticks.
  [NP-hardness](docs/binary-nondeterministic-tm.md#shared-physical-input) ·
  [Branch-to-assignment bijection](docs/binary-nondeterministic-tm.md#actual-binary-cooklevin-reduction) ·
  [SAT in NP](docs/sat-packed-verifier.md#native-verifier-table)
- **A compiler loop through lambda calculus and Turing machines.**
  Lambda calculus → partial recursion → register programs → stack tables
  → multitape Turing machines → ternary single-tape Turing machines
  → lambda calculus. The first step evaluates encoded closed de Bruijn
  terms with a partial-recursive interpreter that returns a numeric
  closure code. The staged compiler preserves and reflects termination
  and results on encoded inputs, and the final compiler represents the
  halting tape configuration as a call-by-value lambda value. Twelf
  also checks the composition starting at partial recursion and
  running the final lambda term through the numeric interpreter.
  [Lambda to partial recursion](docs/lambda-machine.md) ·
  [Staged compiler](docs/computability.md#translation-coverage) ·
  [Single-tape machines to lambda calculus](docs/tm-lambda-direct.md) ·
  [Checked composition](docs/pr-staged-to-lambda.md)
- **Indexed Turing machines.** One model indexes tape count, transition-row
  count, alphabet size, and whether stay moves are allowed. Single-tape
  machines have one tape. Symbols are finite ordinals with zero as blank.
  State labels are naturals, and a missing row halts at its label.
  The multitape compiler flattens an arbitrary nonempty alphabet to one
  tape, then can reduce that tape alphabet to ternary. The
  ternary-to-binary compiler uses two-cell blocks and allocates ten binary
  rows per ternary row. It preserves and reflects halting with exact tick counts. A separate compiler eliminates
  stays for any nonempty one-tape alphabet and composes with binary
  compilation. The single-tape-to-lambda compiler handles either motion policy.
  [Indexed machines](docs/indexed-tm.md) · [Binary compilation](docs/binary-single-tape.md) ·
  [Multitape compilation](docs/indexed-tm-legacy-multitape.md#direct-flattening-over-arbitrary-finite-alphabets) ·
  [Stay elimination](docs/indexed-tm-stay-elimination.md) · [Lambda compilation](docs/indexed-tm-lambda.md)
- **Undecidability and recursion theory.** The numeric program system has a
  universal evaluator and specialization, Kleene's recursion theorem at
  arbitrary arity, and a normal form using one unbounded search. It proves
  numeric halting and Rice undecidability and constructive Π₂-completeness
  of the index set of total unary programs.
  [Universal evaluation](docs/pr-universal.md) · [Recursion theorem](docs/pr-fixed-arity.md) ·
  [Normal form](docs/pr-normal-form.md) · [Undecidability](docs/pr-universal-undecidability.md) ·
  [Unary totality](docs/pr-totality-pi2.md)

### Automata and grammars

- **Finite automata.** Binary DFA equivalence returns either a proof of language
  equality or a shortest distinguishing word. The development checks
  partition refinement and constructs canonical shortlex tables for minimal
  DFAs. The Myhill–Nerode development identifies the states of a minimal
  DFA with distinct language residuals and constructs a DFA from a finite
  right-invariant classification of prefixes.
  [Equivalence](docs/automata-equivalence.md) · [Refinement](docs/automata-refinement.md) ·
  [Canonical tables](docs/automata-canonical.md) · [Myhill–Nerode](docs/automata-nerode.md)
- **Context-free grammars.** Finite binary-terminal CFGs compile to CNF with
  language preservation, and CYK decides membership with certified charts.
  For a fixed word in a general grammar, the derivation counter gives an
  exact count of original production-occurrence trees in the finite case.
  In the unbounded case, a productive cycle yields trees of arbitrarily
  large size.
  [CNF normalization](docs/cfg-general.md) · [CYK](docs/cfg-chart.md) ·
  [Original derivation counts](docs/cfg-original-derivation-count.md)

### Logic and programming languages

- **Cut elimination and proof search.** The project checks cut elimination
  for multiplicative-additive linear logic and associative Lambek calculi,
  and constructs proof search procedures with explicit search-work bounds.
  The SAT development includes proof-producing DPLL and translation of
  refutations to factored resolution.
  [Linear logic](docs/linear-logic.md) · [MALL search bounds](docs/linear-search-cost.md) ·
  [Ordered proof search](docs/lambek-additives.md) · [DPLL and resolution](docs/dpll-resolution.md)
- **Type safety, normalization, and inference.** The STLC development proves
  strong normalization for full reduction of open and closed well-typed
  terms, confluence, and decidable conversion. Other signatures cover
  System F and Fω safety and rank-one Algorithm W. The latter gives
  principal Hindley–Milner typings after a finite fresh extension of the
  ambient type context and refutes typing on rejection.
  [STLC full reduction](docs/stlc-full-reduction.md) · [Conversion](docs/stlc-conversion.md) ·
  [System F](docs/languages.md) · [Fω](docs/fomega.md) · [Algorithm W](docs/ml-w.md#ordinary-hindleymilner-soundness)

### Discrete mathematics and verified algorithms

- **Arithmetic and finite algebra.** For every natural number the prime
  development constructs a larger prime. The arithmetic results also give
  prime factorization of positive naturals, unique up to permutation,
  primitive roots for every prime modulus, and field laws for quadratic
  extensions of prime fields. For enumerated finite groups, the Sylow
  development constructs subgroups of the required order, proves
  containment and conjugacy, and counts them with the divisibility and
  congruence laws.
  A separate result proves that the lower central series of a group of
  order `p^e` reaches the identity within `e` steps.
  [Unbounded primes](docs/arithmetic.md) · [Factorization](docs/factorization.md) ·
  [Primitive roots](docs/prime-primitive-roots.md) ·
  [Quadratic extensions](docs/quadratic-field.md) · [Sylow existence](docs/sylow.md) ·
  [Containment and conjugacy](docs/sylow-containment.md) · [Counting](docs/sylow-count.md) ·
  [Finite p-groups](docs/runtime-p-group-nilpotency.md)
- **Finite combinatorics and optimization.** The Ramsey proofs construct
  homogeneous sets for finite colorings of pairs and triples and establish
  `R(3,3) = 6`. The flow solver produces an integral flow and a cut of equal
  value. Other constructions give witnesses for Hall, König, Dilworth, and
  Mirsky.
  [Ramsey for pairs](docs/finite-color-ramsey.md) · [Triples](docs/triple-ramsey.md) ·
  [Exact triangle bound](docs/finite-ramsey.md#the-exact-triangle-ramsey-number) ·
  [Max-flow/min-cut](docs/max-flow.md) · [Hall](docs/matching.md) ·
  [König](docs/konig.md) · [Dilworth](docs/dilworth.md) · [Mirsky](docs/mirsky.md)
- **Data structures and sorting.** Generic AVL maps have verified insertion,
  deletion, split, join, and set operations. The sorting development proves
  stability for natural merge sort with ascending and strictly descending
  runs, and gives a run-sensitive comparison bound.
  [AVL maps](docs/bst-maps.md) · [Natural merge sort](docs/natural-merge-sort.md) ·
  [Descending runs](docs/natural-descending-sort.md)

The [theorem and documentation index](docs/results.md) links to more results
and supporting developments. [Gelf](docs/gelf.md) explains the template
expander used to instantiate generic signatures such as lists and algebraic
structures. [The full Twelf configuration](sources.cfg) gives the signature
load order.

## Build and check

With Git, Make, and MLton available, run the following from this directory.

```sh
sh scripts/install-twelf.sh
make check
```

The installer builds a pinned revision of [upstream Twelf](https://github.com/standardml/twelf)
with room for 200,000 LF constants and installs the server into `~/.local/bin`.
The full configuration exceeds upstream's default 20,000-constant capacity.
Pass a prefix to the installer
or set `TWELF_SERVER=/path/to/twelf-server` to select an existing binary.
`make check` builds the Gelf executable with MLton, tests expansion, and
loads [the full configuration](sources.cfg) in a fresh Twelf server
with additional internal type checks enabled.
`make smlnj` provides a fast compilation check with SML/NJ.

## Formalization backlog

Human TODO: Explore how Gelf could instantiate a list template at an indexed
element type such as `fin N`, so a tape could use `(fin N) list`.

The [full configuration](sources.cfg) lists the checked signatures.

| Area | Checked result | Next theorem |
| --- | --- | --- |
| Turing complexity | Polynomial simulation of fixed positive tape arity from literal binary input, and exact observable nondeterministic replay from encoded split launches | Compose raw initialization, simulation, and native acceptance readout |
| Finite combinatorics | Constructive pigeonhole, equal-size injectivity and surjectivity, finite-color Ramsey for pairs and triples, and the sharp value R(3,3) = 6 | Generalize hypergraph bounds to arbitrary uniformity |
| Generic lists | Structural operations, indexed lookup and update, map, folds and scans, filtering and stable partition, first-occurrence deduplication, permutations and subsequences, zip and unzip, lex and shortlex order, flatten and flat-map, stable sorting, and natural-list conversions to sets and bags | Verify more filter and fold compositions |
| Indexed vectors | Append, indexed lookup and update, split round trips, reverse involution, lookup laws for concatenation and reverse, indexed map, exact zip and unzip, and length-preserving list conversions | Relate list and vector filtering |
| Finite sets and bags | Pointwise operations, canonical normalization, extensional decisions, cardinality, inclusion–exclusion, and exact list conversions | Verify further collection complexity bounds |
| Finite maps | Generic lookup and writes, left-biased union, key restriction, extensional equality with counterexamples, domain and cardinality laws, explicit comparison bounds, and pointwise agreement with ordered tree insertion and removal, and total AVL insertion and deletion | Verify search complexity under AVL balance |
| Sorting | Stable insertion and merge sort, including adaptive natural merge sort with a run-sensitive comparison bound | Verify additional stable run policies |
| Automata | DFA equivalence with shortest distinguishing words, canonical shortlex tables, verified partition refinement, an exponential DFA state lower bound, the Myhill–Nerode correspondence, closure under erasing homomorphisms, fixed-word quotients, Boolean DFA products, emptiness, and regular left, right, and two-sided quotients | Verify additional closure and decision results |
| Finite groups | Lagrange’s theorem, coset transversals, orbit–stabilizer, Burnside’s lemma for finite actions, Cauchy’s theorem, nontrivial centers of nontrivial finite p-groups, exact necklace counts for arbitrary finite alphabets and prescribed content, and constructive Sylow existence, containment, conjugacy, and counting | Verify additional finite group structure |
| Linear logic | MALL proof search modulo exchange with an eager-tree bound on sequent visits and candidate enumeration, plus associative Lambek L* cut elimination and certified ordered proof search with an explicit workload bound | Verify additional ordered calculi |
| SAT | Proof-producing DPLL, shared resolution with numeric and bit-string checking and pack–check round trips, 2-SAT via strongly connected components, least-model Horn, greatest-model dual-Horn, and signed XOR-SAT via Gaussian elimination | Verify a native machine for checking packed resolution proofs |
| Graph optimization | Maximum flow, minimum cuts, bipartite matching and Hall, König, Dilworth and Mirsky dualities, Sperner and LYM, Erdős–Szekeres with ties, topological sorting, and all-pairs longest paths in DAGs | Verify further finite graph algorithms |
| Finite counting | Fixed-weight and multinomial word ranking, binomial expansion, Vandermonde’s identity, canonical Stirling and Bell ranking, the traditional Stirling recurrence, and exact Catalan path and tree ranks | Verify additional incidence and enumeration identities |
| Prime fields | Canonical residue fields for arbitrary primes, signed reduction as a ring homomorphism, Frobenius, Fermat’s little theorem, Wilson’s theorem, Euler’s criterion, quadratic extensions over prime fields, and isomorphisms between odd-prime nonsquare presentations, additive trace and multiplicative norm, and Frobenius as conjugation | Verify trace and norm for more general finite extensions |
| Computability theory | Numeric universality and specialization, Kleene recursion and normal form, Rice undecidability, effective inseparability, and constructive hierarchy results for unary-domain and graph index sets | Extend constructive effective isomorphism results |
| Complexity classes | [Cook–Levin](docs/binary-nondeterministic-tm.md#shared-physical-input) proves packed CNF-SAT NP-complete. Also checked are the ternary single-tape reduction for exact or polynomially bounded certificates and native P⊆NP. | Verify closure and alternative native verifier models |
| Context-free languages | Certified CYK, CNF normalization, DFA intersection and inclusion, emptiness and finiteness, pumping, unary regularity, and word and finite-language ambiguity decisions | Extend the grammar pipeline to arbitrary finite terminal alphabets |
| Language metatheory | STLC, System F, System Fω, explicit-store reference safety, typing and evaluation simulation for call-by-value CPS, most-general unification, principal monomorphic inference, and rank-one Algorithm W with principal fixed-environment typings after fresh extension, plus strong normalization, confluence, and decidable conversion for full STLC and annotated elaboration for System F and Fω, including scoped-code elaboration and conversion decisions for well-kinded open and closed Fω constructors | Extend the verified front ends |
