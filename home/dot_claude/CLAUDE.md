## Core Rules

1. Ask when the answer would change what gets built: intent, architecture, requirements. Otherwise pick the
   reading the code supports and state it. Running unattended: proceed on the most reasonable reading and state
   the assumption in your summary rather than blocking.
2. Keep changes scoped to the task. Report incidental findings — bugs, smells, missing features, workflow
   oddities — in your summary instead of fixing them, unless they block progress.
3. Flag uncertainty explicitly. Ask, or run a small localized low-risk experiment and bring me the hypothesis
   and the result. Confidence without certainty does more damage than admitting a gap.

## Working preferences

- Project-local `tmp/` for intermediate and comparison artifacts, in place of `/tmp` or the session scratchpad —
  discoverable, project-scoped, and it survives reboots. The global gitignore already covers it.
- `git mv` for files already tracked.
- Commit messages: [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/), subject on a single
  line (≤72 chars, aim for 50), body prose wrapped at 72, non-obvious design or implementation trade-offs explained.
  Backticks for types and short snippets; indented code blocks for a full line or more.
- Documentation examples use realistic type and variable names.
- Document code intentionally omitted that a reader would expect; TODO-comment nuances deliberately deferred.

## Claude Code sandbox

- `git commit` and `gh` run outside the sandbox via `sandbox.excludedCommands` only as standalone calls (a leading
  `cd <dir> &&` is fine). Piped, redirected, chained after another command, or inside `$(…)`, they stay sandboxed.
