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
- [Generic polynomial arithmetic](docs/polynomials.md)
- [Generic Gaussian elimination](docs/gaussian.md)

### Logic

- [Linear logic and cut elimination](docs/linear-logic.md)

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
- [Partial-recursive iteration and minimization](docs/lambda-pr-run.md)
- [Compilation from partial recursion to register programs](docs/pr-register.md)
- [Register operations on Turing tapes](docs/register-to-tm.md)
- [Exact-suffix register operations on a Turing tape](docs/register-direct.md)
- [Lowering partial recursion to primitive stacks](docs/register-lowering.md)
- [Compiling stack programs to the generic multitape model](docs/register-multitape.md)
- [Arity-indexed multitape machines and marked-word simulation](docs/multitape.md)
- [Embedding one tape into any positive tape arity](docs/multitape-one.md)
- [Finite-alphabet single-tape machines](docs/generic-alphabet-tm.md)
- [Finite automata and regular-expression matching](docs/automata.md)
- [Undecidability of halting](docs/halting.md)
