# CLAUDE.md

Claude Code guidance for this repository. The canonical agent instructions live in AGENTS.md.

@AGENTS.md

## Plugin Setup

The repo does not set plugins. The maintainer enables the Elixir set per machine, in the untracked
`.claude/settings.local.json`:

```bash
claude plugin marketplace add georgeguimaraes/claude-code-elixir
for p in elixir-dev mix-format mix-credo mix-compile; do
  claude plugin install "$p@claude-code-elixir" --scope local
done
```

The workflow plugins the notes here refer to (`superpowers`, `code-review`) are per-user, not set by the repo:

```bash
claude plugin install superpowers@claude-plugins-official
claude plugin install code-review@claude-plugins-official
```

## Claude-specific notes

- Run `mix precommit` before every commit; for anything touching docs or `mix.exs` package config also run `mix docs` and `mix hex.build`.
- Use the `superpowers` skills for non-trivial work (brainstorming before new features, test-driven-development, verification-before-completion).
  Past design material is in `docs/superpowers/`.
- Use `/code-review` for review; it should not modify code.
- Use the `update-dependencies` skill for dep bumps, then `mix usage_rules.sync`.
- Never run `mix hex.publish` yourself; releases are a human step.
- Keep AGENTS.md as the single source of truth; do not copy its content here.
