#!/usr/bin/env bash
# Simple reminder script: warns when there are pending changes and the last commit is older than a threshold.

set -euo pipefail

threshold_minutes="${1:-60}"
if ! [[ "$threshold_minutes" =~ ^[0-9]+$ ]]; then
  echo "Usage: $0 [minutes]" >&2
  echo "minutes must be a positive integer." >&2
  exit 2
fi

if ! repo_root=$(git rev-parse --show-toplevel 2>/dev/null); then
  echo "Error: not inside a git repository." >&2
  exit 2
fi

cd "$repo_root"

pending_changes=$(git status --porcelain)
if [[ -z "$pending_changes" ]]; then
  echo "No pending changes. Nothing to commit right now." >&2
  exit 0
fi

last_commit_epoch=$(git log -1 --format=%ct 2>/dev/null || echo 0)
if [[ "$last_commit_epoch" -eq 0 ]]; then
  echo "Repository has no commits yet. Consider committing the current changes." >&2
  git status -sb
  exit 1
fi

current_epoch=$(date +%s)
elapsed_minutes=$(( (current_epoch - last_commit_epoch) / 60 ))

echo "Pending changes detected:"
git status -sb

if (( elapsed_minutes >= threshold_minutes )); then
  echo "Reminder: last commit was ${elapsed_minutes} minutes ago (threshold ${threshold_minutes})." >&2
  exit 1
else
  echo "Last commit was ${elapsed_minutes} minutes ago (< ${threshold_minutes})." >&2
  exit 0
fi
