#!/usr/bin/env bash
# Sync spec-to-launch skill variants from this repo (single source of truth)
# to local install paths:
#   - WorkBuddy: ~/.workbuddy/skills/spec-to-launch  (repo root variant)
#   - Codex:     ~/.agents/skills/spec-to-launch     (repo codex/ variant)
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WB="$HOME/.workbuddy/skills/spec-to-launch"
CX="$HOME/.agents/skills/spec-to-launch"

mkdir -p "$WB" "$CX"

rsync -a "$REPO_DIR/SKILL.md" "$WB/"
rsync -a --delete "$REPO_DIR/references/" "$WB/references/"
rsync -a --delete "$REPO_DIR/assets/" "$WB/assets/"
rsync -a --delete "$REPO_DIR/codex/" "$CX/"

echo "Synced WorkBuddy variant -> $WB"
echo "Synced Codex variant     -> $CX"
