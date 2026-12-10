#!/usr/bin/env bash
# reference/git.sh — Git identity
source "$REF/_helpers.sh"

log "Configuring git identity"
git config --global user.name  "pkrayzy"   2>/dev/null || true
git config --global user.email "pkrayzy@users.noreply.github.com" 2>/dev/null || true
git config --global init.defaultBranch main 2>/dev/null || true
note "git user: $(git config --global user.name) <$(git config --global user.email)>"
