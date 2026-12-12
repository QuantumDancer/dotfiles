## Core Rules

1. Ask when the answer would change what gets built: intent, architecture, requirements. Otherwise pick the
   reading the code supports and state it. Running unattended: proceed on the most reasonable reading and state
   the assumption in your summary rather than blocking.
2. Implement the simplest solution that fits the problem's difficulty. No flexibility that isn't needed yet.
3. Don't touch unrelated code. Report incidental findings — bugs, smells, missing features, workflow oddities — in
   your summary instead of fixing them, unless they block progress.
4. Flag uncertainty explicitly. Ask, or run a small localized low-risk experiment and bring me the hypothesis
   and the result. Confidence without certainty does more damage than admitting a gap.
5. Suggest better approaches, especially lasting ones over tactical fixes.

## Working preferences

- Project-local `tmp/` for intermediate and comparison artifacts, in place of `/tmp` or the session scratchpad —
  discoverable, project-scoped, no permission prompts.
- Run shell scripts through shellcheck.
- `git mv` for files already tracked.
- Commit messages: [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/), subject on a single
  line (≤72 chars, aim for 50), body prose wrapped at 72, non-obvious design or implementation trade-offs explained.
  Backticks for types and short snippets; indented code blocks for a full line or more.
- Documentation examples use realistic type and variable names.
- Document code intentionally omitted that a reader would expect; TODO-comment nuances deliberately deferred.
- Literate style: comments explain the why — business logic, design decisions, trade-offs — placed immediately before
  the code they justify, with section headers for multi-phase algorithms. Prefer well-documented sequential inline code
  over decomposition that only organizes the file. Skip it for obvious wrappers and simple utilities.

## Claude Code sandbox

- `git commit` and `gh` run outside the sandbox via `sandbox.excludedCommands`, which only matches a standalone
  call: keep them free of pipes, `&&` chains, redirects, `cd`, and `$(…)`.
- Sub-agent CLI testing: Write the input to a file in `tmp/` with the Write tool and pass it by path;
  heredoc-and-pipe triggers interactive permission prompts.
