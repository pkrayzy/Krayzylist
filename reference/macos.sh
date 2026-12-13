#!/usr/bin/env bash
# reference/macos.sh — macOS system preferences
source "$REF/_helpers.sh"

log "Applying macOS defaults"

# Dock size (56 px)
defaults write com.apple.dock tilesize -int 56 2>/dev/null || true

# Tiled windows have margins (seconds between snap animations)
defaults write com.apple.dock show-margin -bool true 2>/dev/null || true

# Dock autohide: remove delay, speed up animation
defaults write com.apple.dock autohide-delay -float 0 2>/dev/null || true
defaults write com.apple.dock autohide-time-modifier -float 0.75 2>/dev/null || true

# Dock minimize effect: suck
defaults write com.apple.dock mineffect -string suck 2>/dev/null || true

killall Dock 2>/dev/null || true

# Globe key does nothing (fn / globe on Magic Keyboard)
defaults write -g com.apple.keyboard.fnState -int 0 2>/dev/null || true

# Finder: open in List view, group by Kind, sort by name
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv" 2>/dev/null || true
defaults write com.apple.finder FXPreferredGroupBy -string "Kind" 2>/dev/null || true
defaults write com.apple.finder FXPreferredSortOrder -string "Name" 2>/dev/null || true
defaults write com.apple.finder ShowPathbar -bool true 2>/dev/null || true

# Trackpad scroll speed: second fastest (0.0 = slowest, 1.0 = fastest).
# Requires a logout/restart to take effect.
defaults write -g com.apple.trackpad.scrolling -float 0.75 2>/dev/null || true

# Trackpad tracking (cursor) speed: fifth slowest.
# System Settings slider has 10 notches mapping to scaling 0.0–3.0 → notch 5 ≈ 1.5.
# Takes effect at next login.
defaults write -g com.apple.trackpad.scaling -float 1.5 2>/dev/null || true

# Tap to click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true 2>/dev/null || true

# App Expose: swipe down with three fingers
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerVertSwipeGesture -int 2 2>/dev/null || true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadThreeFingerVertSwipeGesture -int 2 2>/dev/null || true

# Window animation speed (5.0 = fast).
defaults write com.apple.WindowManager AnimationSpeed -float 5.0 2>/dev/null || true

# Wake for network access: always (Wake On Magic Packet).
# Controlled via pmset, not defaults write; applies to both AC and battery (-a).
pmset -a womp 1 2>/dev/null || true

# Turn off auto-rearrange Spaces based on most recent use in Mission Control.
defaults write com.apple.dock mru-spaces -bool false 2>/dev/null || true

# Turn off Mission Control / Application-Windows shortcuts triggered by up/down arrows.
# com.apple.symbolichotkeys: 32 = Mission Control (Ctrl+↑), 35 = Application Windows (Ctrl+↓).
# Also 44/45 = move left/right a space (Ctrl+← / Ctrl+→).
# Set via PlistBuddy because defaults write can't edit nested dicts safely.
# Add the parent dict and each entry if missing (fails silently if already present),
# then flip enabled to 0.
plist="$HOME/Library/Preferences/.GlobalPreferences.plist"
/usr/libexec/PlistBuddy -c "Add :AppleSymbolicHotKeys dict" "$plist" 2>/dev/null || true
for hotkey in 32 35 44 45; do
    /usr/libexec/PlistBuddy -c "Add :AppleSymbolicHotKeys:${hotkey} dict" "$plist" 2>/dev/null || true
    /usr/libexec/PlistBuddy -c "Set :AppleSymbolicHotKeys:${hotkey}:enabled 0" "$plist" 2>/dev/null || true
done

# Exclude directories from Spotlight indexing. Per-folder Spotlight exclusions
# live in the root-owned /.Spotlight-V100/VolumeConfiguration.plist as binary
# alias records, so they cannot be added cleanly from an unprivileged script.
# Add these manually via System Settings > Spotlight > Spotlight Privacy:
#   ~/Library/Caches
#   ~/Library/pnpm
#   ~/Library/Application Support/Claude
#   ~/Library/Application Support/Codex
#   ~/Library/Application Support/Cursor
#   ~/Library/Application Support/Antigravity
#   ~/.claude
#   ~/.codex
#   ~/.cursor
#   ~/.gemini
#   ~/.grok
#   ~/Github

# Show battery percentage in menu bar
defaults write com.apple.controlcenter BatteryShowPercentage -bool true 2>/dev/null || true

# Mail preferences — commented out: Mail stores its preferences in the
# system-protected container ~/Library/Containers/com.apple.mail/, which is
# not writable by `defaults` as a normal user. Uncomment and run with sudo
# (or set manually in Mail > Settings > Viewing) if you have admin rights.
# List preview: 3 lines
# defaults write com.apple.mail AutoPreview -int 3 2>/dev/null || true
# Summarize Message Previews: Off
# defaults write com.apple.mail SummarizeMessagePreviews -bool false 2>/dev/null || true
# Message list font size: 13
# defaults write com.apple.mail MessageListFontSize -int 13 2>/dev/null || true
# Color quoted text: Off
# defaults write com.apple.mail ColorQuotedText -bool false 2>/dev/null || true

killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true

note "macOS defaults applied (Mail keys are manual-only — see comments above)"
