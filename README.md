# Hugely Slopped Twelf formalizations

HUMAN PART:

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

## Contents

### Gelf and project conventions

- [Template syntax, contracts, and checked list examples](docs/gelf.md)
- [Development practices](docs/AGENTS.md)

### Mathematics

- [Arithmetic and unboundedness of the primes](docs/arithmetic.md)
- [Euclidean GCD, Bézout’s identity, and Euclid’s lemma](docs/gcd.md)
- [Existence and uniqueness of prime factorization](docs/factorization.md)
- [Rational equality and field laws](docs/rational-laws.md)
- [Vectors, finite sets, bags, and trees](docs/collections.md)
- [Generic search trees, rotations, and AVL insertion](docs/bst-maps.md)
- [Galois connections and induced closure operators](docs/galois-connections.md)
- [Least fixed points by bounded monotone iteration](docs/finite-iteration.md)
- [Finite powerset lattice and implication](docs/finite-powerset.md)
- [Finite direct image and preimage adjunction](docs/finite-powerset-image.md)
- [Boolean matrices and finite relation composition](docs/boolean-matrices.md)
- [Generic binary tree measures and traversals](docs/tree-structural.md)
- [Generic tree folds and fusion](docs/tree-folds.md)
- [Indexed vector operations and laws](docs/vectors.md)
- [Generic vector map and zip](docs/vector-combination.md)
- [Generic list membership, permutations, folds, scans, and filtering](docs/list-laws.md)
- [Stable filter fusion, map commutation, and fold simulation](docs/list-fusion.md)
- [Generic structural list operations and laws](docs/list-structural.md)
- [Generic zip and unzip](docs/list-zip.md)
- [Generic algebra and lattices](docs/algebra.md)
- [Chinese remainder theorem](docs/crt.md)
- [Residue fields for arbitrary primes](docs/prime-residue.md)
- [Quadratic field extensions over prime fields](docs/quadratic-field.md)
- [Primitive roots at every prime modulus](docs/prime-primitive-roots.md)
- [Finite graph search and shortest paths](docs/graphs.md)
- [Certified topological sorting and cycle detection](docs/topological.md)
- [Certified strongly connected components](docs/graph-scc.md)
- [Constructive finite combinatorics](docs/combinatorics.md)
- [Bipartite matching and Hall’s condition](docs/matching.md)
- [Bipartite matching via integral flow](docs/matching-flow.md)
- [König duality for bipartite matchings](docs/konig.md)
- [Constructive Dilworth duality](docs/dilworth.md)
- [Constructive Mirsky duality](docs/mirsky.md)
- [Constructive Sperner theorem](docs/sperner.md)
- [Constructive LYM inequality](docs/lym.md)
- [Constructive pigeonhole, injections, and surjections](docs/pigeonhole.md)
- [Constructive Erdős–Szekeres subsequences](docs/erdos-szekeres.md)
- [Constructive finite two-color Ramsey theorem](docs/finite-ramsey.md)
- [Constructive Ramsey theorem for finitely many colors](docs/finite-color-ramsey.md)
- [Constructive finite-color Ramsey theorem for triples](docs/triple-ramsey.md)
- [Multinomial counting by exact word ranking](docs/multinomial.md)
- [Stirling numbers by exact set-partition ranking](docs/stirling.md)
- [Catalan reflection and full binary-tree ranks](docs/catalan.md)
- [Finite-group Lagrange and orbit–stabilizer theorems](docs/finite-lagrange.md)
- [Constructive Cauchy theorem for finite groups](docs/group-cauchy.md)
- [Cyclicity of prime-order groups and abelianness at prime-square order](docs/prime-order-groups.md)
- [The conjugation class equation and the center of a finite p-group](docs/finite-p-group-center.md)
- [Central normal subgroups of prime order](docs/central-subgroup-order-p.md)
- [Runtime quotients of finite groups](docs/runtime-group-quotients.md)
- [Reusable runtime group algebras and a central-series step](docs/runtime-group-algebras.md)
- [Prime-period finite orbits and fixed-point counts](docs/cyclic-orbits.md)
- [Prime-modular binomial counts for Sylow existence](docs/sylow-binomial.md)
- [Constructive Sylow subgroup existence](docs/sylow.md)
- [Constructive Sylow containment and conjugacy](docs/sylow-containment.md)
- [Exact Sylow subgroup count and prime congruence](docs/sylow-count.md)
- [Finite action counting and Burnside’s formula](docs/burnside.md)
- [Binary necklace counting for all positive lengths](docs/necklaces.md)
- [Constructive max-flow and min-cut](docs/max-flow.md)
- [Bottleneck flow augmentation](docs/edmonds-karp.md)
- [Binomial coefficients and fixed-weight subsets](docs/binomial.md)
- [Vandermonde’s identity](docs/vandermonde.md)
- [Verified stable sorting](docs/sorting.md)
- [The comparison-sorting lower bound](docs/comparison-sorting.md)
- [Stable merge sort and comparison bound](docs/merge-sort.md)
- [Adaptive stable merge sort by natural runs](docs/natural-merge-sort.md)
- [Natural merge sort with both run directions](docs/natural-descending-sort.md)
- [Generic polynomial arithmetic](docs/polynomials.md)
- [Generic Gaussian elimination](docs/gaussian.md)

### Logic

- [Linear logic and cut elimination](docs/linear-logic.md)
- [Constructive MALL proof search](docs/linear-search.md)
- [MALL search work and branch enumeration](docs/linear-search-cost.md)
- [Associative Lambek calculus and cut elimination](docs/lambek.md)
- [Cut elimination and proof search for ordered units and additives](docs/lambek-additives.md)
- [Verified SAT certificates](docs/sat.md)
- **Cook–Levin theorem (checked).** Packed CNF-SAT is NP-complete for the machine and input encodings used here.
  The [NP-hardness proof](docs/binary-nondeterministic-tm.md#shared-physical-input)
  builds a fixed single-tape reducer that runs in polynomial time and emits
  a satisfiable formula exactly when the source has a bounded accepting branch.
  The [SAT-in-NP proof](docs/sat-packed-verifier.md) gives a native verifier
  with polynomial certificate length and running time.
- [Cook–Levin tableau construction](docs/cook-levin.md)
- [Cook–Levin on one ternary tape](docs/cook-levin-single-literal.md)
- [Binary nondeterministic machines and literal branch certificates](docs/binary-nondeterministic-tm.md)
- [Observable acceptance on an output tape](docs/binary-observable-acceptance.md)
- [Literal certificates for arbitrary finite branching](docs/finite-branching.md)
- [Exact counts of bounded accepting paths](docs/finite-branch-count.md)
- [Bounded binary nondeterminism and the fixed single-tape SAT reduction](docs/binary-observable-single.md)
- [Cook–Levin outputs and native SAT acceptance](docs/cook-levin-native-sat-interface.md)
- [Concrete runtime components for the SAT compiler](docs/cook-levin-runtime.md)
- [Runtime transition clause emitter](docs/cook-levin-runtime-emitter.md)
- [Transition controller execution counts](docs/cook-levin-controller-cost.md)
- [Runtime initial-row clause emitter](docs/cook-levin-open-row-emitter.md)
- [Runtime input setup and polynomial policies](docs/cook-levin-policy-runtime.md)
- [Proof-producing DPLL](docs/sat-dpll.md)
- [DPLL refutations in factored resolution](docs/dpll-resolution.md)
- [Shared resolution certificates](docs/resolution-dag.md)
- [Packed CNF to 3-CNF normalization](docs/sat-three-cnf.md)
- [Certified Horn and dual-Horn SAT solving](docs/horn-sat.md)
- [Signed XOR-SAT via binary Gaussian elimination](docs/xor-sat.md)
- [SAT to clique with exact graph size](docs/sat-clique.md)
- [Clique, independent set, and vertex cover](docs/clique-vertex-cover.md)
- [Vertex cover to Boolean set cover](docs/vertex-set-cover.md)
- [Certified 2-SAT](docs/two-sat.md)
- [Graph 3-coloring via SAT](docs/coloring.md)

### Programming languages

- [STLC and System F safety](docs/languages.md)
- [STLC call-by-value normalization](docs/stlc-normalization.md)
- [Bidirectional elaboration into explicit System F](docs/system-f-elaboration.md)
- [Decidable beta conversion for open and closed Fω constructors](docs/fomega-beta-decision.md)
- [Full STLC reduction and accessibility certificates](docs/stlc-full-reduction.md)
- [Decidable full STLC conversion](docs/stlc-conversion.md)
- [STLC with mutable references](docs/stlc-ref.md)
- [Typed call-by-value CPS translation](docs/stlc-cps.md)
- [Finite-type substitutions and unification](docs/unification.md)
- [Principal monomorphic type inference](docs/ml-inference.md)
- [Principal inference under rank-one schemes](docs/ml-w.md)
- [System F type synthesis and operational erasure](docs/typecheck.md)
- [System Fω kinding, conversion, and term safety](docs/fomega.md)

### Computability

- [Models and verified compilation from partial recursion to lambda calculus](docs/computability.md)
- [First-order lambda evaluation and its continuation machine](docs/lambda-machine.md)
- [Turing machine determinism and exact halting fuel](docs/turing-determinism.md)
- [Turing table relocation and linking](docs/turing-link.md)
- [Compilation from partial recursion to Turing machines](docs/pr-to-tm.md)
- [Translation from Turing machines to partial recursion](docs/tm-to-pr.md)
- [Direct compilation from Turing machines to lambda calculus](docs/tm-lambda-direct.md)
- [The staged partial-recursive round trip](docs/pr-staged-to-lambda.md)
- [Machine simulation costs](docs/complexity.md)
- [Finite-alphabet encoding overhead](docs/alphabet-cost.md)
- [Costed polynomial-time reductions](docs/reductions.md)
- [Polynomial-time tape simulation and decision languages](docs/poly-time.md)
- [Partial-recursive iteration and minimization](docs/lambda-pr-run.md)
- [Compilation from partial recursion to register programs](docs/pr-register.md)
- [Notes on the former direct unary-bank compiler](docs/register-direct.md)
- [Lowering partial recursion to primitive stacks](docs/register-lowering.md)
- [Compiling stack programs to the generic multitape model](docs/register-multitape.md)
- [Arity-indexed multitape machines and marked-word simulation](docs/multitape.md)
- [Embedding one tape into any positive tape arity](docs/multitape-one.md)
- [Finite-alphabet single-tape machines](docs/generic-alphabet-tm.md)
- [Finite automata and regular-expression matching](docs/automata.md)
- [DFA equivalence and shortest counterexamples](docs/automata-equivalence.md)
- [Certified DFA minimization](docs/automata-min.md)
- [Canonical shortlex tables for minimal DFAs](docs/automata-canonical.md)
- [Verified DFA partition refinement](docs/automata-refinement.md)
- [DFA pumping and nonregularity of balanced blocks](docs/automata-pumping.md)
- [Exponential DFA state lower bound](docs/automata-exponential.md)
- [Constructive Myhill–Nerode correspondence](docs/automata-nerode.md)
- [Finite transition maps and syntactic congruence](docs/automata-syntactic-congruence.md)
- [Recognizing finite monoids and their syntactic factors](docs/automata-monoid.md)
- [Regular homomorphic images and inverse images](docs/automata-homomorphism.md)
- [Fixed-word left, right, and two-sided DFA quotients](docs/automata-word-quotients.md)
- [Boolean products of DFAs](docs/automata-product.md)
- [DFA inclusion and shortest directional counterexamples](docs/automata-inclusion.md)
- [DFA emptiness and right quotients by regular languages](docs/automata-regular-quotient.md)
- [Left and two-sided quotients by regular languages](docs/automata-regular-left-quotient.md)
- [Reversal of binary words, regular expressions, and DFAs](docs/automata-reverse.md)
- [DFA language finiteness and finite tries](docs/automata-finite-language.md)
- [Certified context-free parsing](docs/cfg.md)
- [Certified bottom-up CYK charts](docs/cfg-chart.md)
- [Eliminating unit productions before CYK](docs/cfg-unit-normal.md)
- [Binarizing long grammar productions](docs/cfg-binarize.md)
- [Eliminating nullable productions](docs/cfg-nullable.md)
- [CFG normalization with long nullable productions](docs/cfg-long-epsilon.md)
- [CNF normalization for general finite binary CFGs](docs/cfg-general.md)
- [Intersection of a CNF grammar and a DFA](docs/cfg-dfa-intersection.md)
- [CNF emptiness and inclusion in a regular language](docs/cfg-emptiness.md)
- [Constructive CNF pumping lemma](docs/cfg-pumping.md)
- [A DFA compiler for unary context-free languages](docs/cfg-unary-regular.md)
- [Deciding CFG language finiteness](docs/cfg-finiteness.md)
- [Exact CNF parse enumeration and bounded ambiguity](docs/cfg-parse-ambiguity.md)
- [Counting distinct labeled CNF parse trees](docs/cfg-parse-tree-count.md)
- [Arithmetic and chart counts of CNF derivations](docs/cfg-derivation-count.md)
- [Exact production-occurrence ranks for CNF derivations](docs/cfg-occurrence-rank.md)
- [Finite versus unbounded derivations in general CFGs](docs/cfg-productive-cycles.md)
- [Exact original derivation counts in general CFGs](docs/cfg-original-derivation-count.md)
- [A counterexample to context-freeness of the unary powers-of-two language](docs/cfg-noncontextfree-powers.md)
- [Undecidability of halting](docs/halting.md)
- [Specialization of program codes and Rice’s theorem](docs/rice.md)
- [Numeric universal evaluation and fixed-point proofs](docs/pr-universal.md)
- [Kleene’s recursion theorem at arbitrary arity](docs/pr-fixed-arity.md)
- [Numeric halting and Rice undecidability](docs/pr-universal-undecidability.md)
- [Kleene normal form with one unbounded search](docs/pr-normal-form.md)
- [Recognizers and primitive-recursive enumeration](docs/pr-enumeration.md)
- [Decidability by complementary recognizers](docs/pr-decidable.md)
- [Numeric halting completeness](docs/pr-halting-completeness.md)
- [Constructive nonrecognizability of totality and its complement](docs/pr-totality.md)
- [Constructive Π₂ completeness of unary totality](docs/pr-totality-pi2.md)
- [Constructive Σ₂ completeness of witnessed unary gaps](docs/pr-gap-sigma2.md)
- [Creative halting and recursive inseparability](docs/pr-creative.md)
- [Primitive-recursive Schröder–Bernstein for growing injections](docs/pr-cb.md)
- [Numeric compilation of primitive-recursive prefix weakening](docs/pr-code-weakening.md)
- [Numeric argument reindexing](docs/pr-code-reindex.md)
- [Object-level maps over packed numeric lists](docs/pr-code-value-map.md)
- [Deciding validity of numeric program codes](docs/pr-code-validation.md)

## Formalization backlog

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
| Complexity classes | [Cook–Levin](#logic) proves packed CNF-SAT NP-complete. Also checked are the ternary single-tape reduction for exact or polynomially bounded certificates and native P⊆NP. | Verify closure and alternative native verifier models |
| Context-free languages | Certified CYK, CNF normalization, DFA intersection and inclusion, emptiness and finiteness, pumping, unary regularity, and word and finite-language ambiguity decisions | Extend the grammar pipeline to arbitrary finite terminal alphabets |
| Language metatheory | STLC, System F, System Fω, explicit-store reference safety, typing and evaluation simulation for call-by-value CPS, most-general unification, principal monomorphic inference, and rank-one Algorithm W with principal fixed-environment typings after fresh extension, plus strong normalization, confluence, and decidable conversion for full STLC and annotated elaboration for System F and Fω, including scoped-code elaboration and conversion decisions for well-kinded open and closed Fω constructors | Extend the verified front ends |
