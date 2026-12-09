#!/bin/sh
# Push the current branch to BOTH remotes:
#   origin   = team repo   (collaboration)
#   personal = own repo    (backup / independent-mode insurance)
# Usage:  sh scripts/push_all.sh [branch]     (default: current branch)
set -eu

branch=${1:-$(git branch --show-current)}

for remote in origin personal; do
    if git remote get-url "$remote" >/dev/null 2>&1; then
        echo "==> pushing $branch to $remote"
        git push "$remote" "$branch"
    else
        echo "==> skipping $remote (not configured)"
    fi
done

echo "done: $branch pushed to all configured remotes"
