#!/usr/bin/env bash
# Sync every The-Atalaya-Network repo into this folder.
# - Clones repos that exist on GitHub but not locally
# - Fast-forward pulls clean repos on their current branch
# - Skips (never touches) repos with uncommitted changes or diverged branches
#
# Usage: ./sync-repos.sh          (run from anywhere)
# Place in the folder that holds all clones, or set ATALAYA_ROOT to that folder.
set -u
# cron runs with a minimal PATH; make sure gh (homebrew) is reachable
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
ORG="The-Atalaya-Network"
ROOT="${ATALAYA_ROOT:-$(cd "$(dirname "$0")" && pwd)}"
cd "$ROOT"

# 1. Clone anything new in the org (including hidden dirs like .github)
gh repo list "$ORG" --limit 100 --json name --jq '.[].name' | while read -r repo; do
  if [ ! -d "$ROOT/$repo/.git" ]; then
    echo "==> Cloning new repo: $repo"
    gh repo clone "$ORG/$repo" "$ROOT/$repo"
  fi
done

# 2. Pull every local clone
for d in "$ROOT"/*/ "$ROOT"/.github; do
  [ -d "$d/.git" ] || continue
  name=$(basename "$d")

  if [ -n "$(git -C "$d" status --porcelain)" ]; then
    echo "!!  $name: uncommitted changes — SKIPPED (commit or stash first)"
    continue
  fi

  branch=$(git -C "$d" rev-parse --abbrev-ref HEAD)
  if git -C "$d" pull --ff-only --quiet 2>/dev/null; then
    echo "ok  $name ($branch)"
  else
    echo "!!  $name ($branch): not fast-forwardable or no upstream — skipped, needs manual attention"
  fi
done
