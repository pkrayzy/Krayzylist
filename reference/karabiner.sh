#!/usr/bin/env bash
# reference/karabiner.sh — Karabiner-Elements key mappings
source "$REF/_helpers.sh"

log "Setting up Karabiner-Elements configuration"

src="$REPO_DIR/karabiner.edn"
dst_dir="$HOME/.config/karabiner"
dst="$dst_dir/karabiner.edn"

if [[ ! -f "$src" ]]; then
    warn "karabiner.edn not found in repo — skipping"
    return 2>/dev/null || exit 0
fi

mkdir -p "$dst_dir"

if [[ -f "$dst" ]] && diff -q "$src" "$dst" >/dev/null 2>&1; then
    note "~/.config/karabiner/karabiner.edn already matches repo"
else
    cp "$src" "$dst"
    note "Copied karabiner.edn to ~/.config/karabiner/"
fi

if have karabiner-cli || have /Applications/Karabiner-Elements.app/Contents/MacOS/Karabiner-Elements 2>/dev/null; then
    note "Karabiner-Elements detected — reload the config in the app to apply"
else
    note "Karabiner-Elements not installed; install it from https://karabiner-elements.pqrs.org/ then load ~/.config/karabiner/karabiner.edn"
fi
