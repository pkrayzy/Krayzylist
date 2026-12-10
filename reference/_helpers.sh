#!/usr/bin/env bash
# Shared helpers for per-app setup scripts.
# Sourced by each reference/*.sh script.

log()   { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn()  { printf '\033[1;33m!!\033[0m  %s\n' "$*" >&2; }
note()  { printf '      %s\n' "$*"; }
have()  { command -v "$1" >/dev/null 2>&1; }
