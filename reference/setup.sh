#!/usr/bin/env bash
#
# setup.sh — Login setup for a new computer (thin orchestrator)
#
# Runs each per-app setup script in reference/. Safe to run multiple times.
#
# Usage: ./setup.sh

set -euo pipefail

log()   { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn()  { printf '\033[1;33m!!\033[0m  %s\n' "$*" >&2; }
note()  { printf '      %s\n' "$*"; }

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REF="$REPO_DIR/reference"
export REPO_DIR REF

log "Krayzylist login setup — repo: $REPO_DIR"

for script in "$REF"/*.sh; do
    [[ -f "$script" ]] || continue
    [[ "$(basename "$script")" == "_helpers.sh" ]] && continue
    log "→ $(basename "$script")"
    bash "$script"
done

log "Setup complete."
note "Restart your terminal (or run 'source ~/.zshrc') to pick up the shell env."
note "Log out and back in (or reload LaunchAgents) for LaunchAgent-based settings to apply."
