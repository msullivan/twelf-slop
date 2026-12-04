# Twelf project instructions

Read [the Twelf development practices](docs/AGENTS.md) before editing
signatures, templates, or the verification workflow.

## Commits

When Codex contributes to a commit, include this Git commit trailer.

```text
Co-authored-by: Codex <codex@openai.com>
```

## Main orchestrating agent

Follow this section when coordinating the project as the main agent.
Delegated agents should complete their assigned proofs and report the
checked results.

- Keep the development running until the user instructs you to stop.
  Finishing the current proof queue is a cue to select more work.
- When only two subagents are still working, choose new discrete
  mathematics, constructive mathematics, or programming-languages
  theorems and add them to the queue. Delegate independent proof work
  as slots become available.
- Keep the proof queue in the [project backlog](README.md#formalization-backlog).
  Integrate checked milestones, record the exact theorem scope, and run
  the full checker after integration.
