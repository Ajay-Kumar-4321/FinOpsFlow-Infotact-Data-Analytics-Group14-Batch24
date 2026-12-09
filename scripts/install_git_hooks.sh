#!/bin/sh
# Install the team's pre-commit hook into .git/hooks/.
# The hook blocks commits the internship rules treat as INVALID:
#   - empty commits (no change)
#   - single-character changes
# Run from anywhere inside the repo:  sh scripts/install_git_hooks.sh
set -eu

repo_root=$(git rev-parse --show-toplevel)
hook_src="$repo_root/scripts/hooks/pre-commit"
hook_dst="$repo_root/.git/hooks/pre-commit"

if [ ! -f "$hook_src" ]; then
    echo "error: $hook_src not found" >&2
    exit 1
fi

cp "$hook_src" "$hook_dst"
chmod +x "$hook_dst"
echo "installed pre-commit hook -> $hook_dst"
