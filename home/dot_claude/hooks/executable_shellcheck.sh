#!/usr/bin/env bash
# Claude Code PostToolUse hook (Write|Edit): run shellcheck on the file just
# written and hand any findings back to Claude. Replaces the CLAUDE.md
# instruction "run shell scripts through shellcheck", since a hook runs every
# time and an instruction only runs when remembered.
set -euo pipefail

# The hook payload arrives as JSON on stdin; Write and Edit both carry the
# target in tool_input.file_path.
file=$(jq -r '.tool_input.file_path // empty')
[[ -n $file && -f $file ]] || exit 0

# Decide whether this is a script shellcheck understands: a shell extension,
# or an extensionless file with an sh/bash/dash/ksh shebang. zsh is left out
# on purpose: shellcheck does not support it and would only report that.
# chezmoi templates (*.tmpl) are skipped as well, because template directives
# are not valid shell until rendered.
case $file in
  *.tmpl) exit 0 ;;
  *.sh | *.bash | *.dash | *.ksh) ;;
  *.*) exit 0 ;;
  *)
    read -r shebang < "$file" || true
    [[ $shebang =~ ^#!.*[/[:space:]](sh|bash|dash|ksh)([[:space:]]|$) ]] || exit 0
    ;;
esac

# Exit code 2 is how a PostToolUse hook gets its stderr in front of Claude;
# the write itself has already happened, so this reports and does not undo.
if ! findings=$(shellcheck --format=gcc -- "$file" 2>&1); then
  printf 'shellcheck findings in %s:\n%s\n' "$file" "$findings" >&2
  exit 2
fi
