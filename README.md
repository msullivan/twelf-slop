# Twelf formalizations

The project uses Twelf's LF signatures for mathematics and programming
languages, with a Standard ML preprocessor for generic definitions.

## Build and check

With Git, Make, and MLton available, run the following from this directory.

```sh
sh scripts/install-twelf.sh
make check
```

The installer builds a pinned revision of [upstream Twelf](https://github.com/standardml/twelf)
and installs the server into `~/.local/bin`. Pass a prefix to the installer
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
- [Generic algebra and lattices](docs/algebra.md)
- [Chinese remainder theorem](docs/crt.md)
- [Finite graph search and shortest paths](docs/graphs.md)
- [Certified topological sorting and cycle detection](docs/topological.md)
- [Constructive finite combinatorics](docs/combinatorics.md)
- [Bipartite matching and Hall’s condition](docs/matching.md)
- [Integral flows and residual cut certificates](docs/max-flow.md)
- [Binomial coefficients and fixed-weight subsets](docs/binomial.md)
- [Verified stable sorting](docs/sorting.md)
- [Generic polynomial arithmetic](docs/polynomials.md)
- [Generic Gaussian elimination](docs/gaussian.md)

### Logic

- [Linear logic and cut elimination](docs/linear-logic.md)
- [Constructive MALL proof search](docs/linear-search.md)
- [Verified SAT certificates](docs/sat.md)
- [Proof-producing DPLL](docs/sat-dpll.md)
- [Graph 3-coloring via SAT](docs/coloring.md)

### Programming languages

- [STLC and System F safety](docs/languages.md)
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
- [Costed polynomial-time reductions](docs/reductions.md)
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
- [Undecidability of halting](docs/halting.md)
- [Specialization of program codes and Rice’s theorem](docs/rice.md)

## Formalization backlog

Each item identifies the witness or theorem that will make it useful to later
developments. The signatures in [the full configuration](sources.cfg) are
the checked portion of the project.

| Area | Target |
| --- | --- |
| Turing complexity | Bound the length of each compiled tape routine and prove a polynomial bound for the full multitape simulation. |
| Finite combinatorics | Compute a collision when a finite map has a larger domain than codomain. Relate injectivity, surjectivity, and cardinality. |
| Sorting | Return a sorted permutation for a decidable total preorder and prove that equal keys retain their input order. |
| Automata | Decide DFA equivalence or return a distinguishing word, preferably a shortest one. |
| Linear logic | Decide cut-free MALL provability modulo exchange, returning a proof or a refutation. |
| SAT | Check assignments for bounded CNF formulas and compute a satisfying assignment or an unsatisfiability certificate. |
| Graph optimization | Compute a maximum flow with a minimum-cut certificate. Use that development for bipartite matching and Hall’s theorem. |
| Finite counting | Verify binomial coefficients by counting subsets of a fixed size, then prove the binomial theorem over a generic commutative semiring. |
| Computability theory | Formalize effective specialization of coded partial-recursive programs, then apply it to a precise Rice theorem. |
| Complexity classes | State polynomial time under an explicit input and cost model, and verify polynomial-time reductions to SAT. |
