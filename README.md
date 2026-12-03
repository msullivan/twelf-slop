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

- [Gelf syntax, contracts, and checked list examples](docs/gelf.md)
- [Development practices](docs/AGENTS.md)
- [Arithmetic and number representations](docs/arithmetic.md)
- [Programming languages and safety](docs/languages.md)
- [Computability models](docs/computability.md)
- [Vectors, finite sets, bags, and trees](docs/collections.md)
- [Generic algebra and lattices](docs/algebra.md)
- [Algorithmic type synthesis for System F](docs/typecheck.md)
- [Greatest common divisors](docs/gcd.md)
- [Numeric coding for the Turing machine translation](docs/tm-to-pr.md)
- [Rational equality and arithmetic laws](docs/rational-laws.md)
- [Compilation from partial recursion to Turing machines](docs/pr-to-tm.md)
- [First-order closure evaluation for lambda calculus](docs/lambda-machine.md)
- [System Fω kinding, conversion, and term metatheory](docs/fomega.md)
- [Turing machine determinism](docs/turing-determinism.md)
- [Prime factorization](docs/factorization.md)
- [Partial-recursive iteration and minimization](docs/lambda-pr-run.md)
- [Turing table relocation and linking](docs/turing-link.md)
