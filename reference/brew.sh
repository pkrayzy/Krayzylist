#!/usr/bin/env bash
# reference/brew.sh — Homebrew + bundled packages
source "$REF/_helpers.sh"

if ! have brew; then
    log "Installing Homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [[ -d /opt/homebrew/bin ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -d /usr/local/bin ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
else
    log "Homebrew already installed: $(brew --prefix)"
fi

if [[ -f "$REF/Brewfile" ]]; then
    log "Installing Bundled packages"
    brew bundle --file="$REF/Brewfile" || warn "brew bundle reported issues (some formulae may already be present)"
else
    note "No Brewfile found — skipping package install"
fi
