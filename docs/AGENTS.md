# Twelf development practices

Follow the [Twelf style guide](https://twelf.org/wiki/twelf-style-guide/).
Start signatures and templates with a title and authorship comments. Keep
constructors and inference rules grouped by family, align related declaration
colons, and place a mode directly below its family. Separate inference rules
and proof cases with blank lines. Use a slash for constructor and rule names,
lowercase hyphenated family names, and descriptive names for proof cases where
they help locate failures.

Keep shared definitions in the first file that needs them and list prerequisites
before their users in `sources.cfg`. Use topic-specific names in the flat LF
signature. Put executable rules next to their judgment and substantial
metatheory in a separate file. Favor explicit index and premise names when
they clarify a theorem's statement or its induction measure.

Use `%mode`, `%worlds`, and `%total` for checked metatheorems. Record what is
input, what is output, and which LF contexts are covered. Keep conditional
results and definition-only models identifiable in the English documentation.
Use concrete `%query` checks for examples and `%total` for universal claims.
Avoid `%trustme`, `%assert`, and `%unsafe` in the checked configuration.

Give every checked theorem an informal English statement in a Twelf comment
immediately before its judgment declaration. State the hypotheses and the
witness, equality, or refutation produced by the theorem. Mention restrictions
such as closed inputs, a specific encoding, or a supplied certificate when they
change the claim. For mutually checked judgments, state what each judgment
proves. A short statement is enough for a helper lemma. Reuse an existing
comment if it already states the result accurately.

Generic templates start with `%% param` declarations for every supplied
constant. Use `%% requires` for required modes, worlds, totality, or signature
conditions. Document checked examples when adding a template. Commit source
templates and invocation files and leave expanded signatures under `build/`.

Use a separate worktree and branch for delegated proof work. Run the Twelf
server on the changed files in dependency order, check that the server reports
success, and record the load order and exact statements in `docs/`. Commit
each working milestone. Run `make -C twelf check` after integration.
