#!/usr/bin/env bash
# reference/ollama.sh — Ollama environment tuning (LaunchAgent plist)
source "$REF/_helpers.sh"

log "Setting up Ollama environment tuning"

plist_dir="$HOME/Library/LaunchAgents"
plist="$plist_dir/com.ollama.env.plist"

mkdir -p "$plist_dir"

cat > "$plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.ollama.env</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/sh</string>
    <string>-c</string>
    <string>launchctl setenv OLLAMA_CONTEXT_LENGTH 32768; launchctl setenv OLLAMA_FLASH_ATTENTION 1; launchctl setenv OLLAMA_KV_CACHE_TYPE q4_0; launchctl setenv OLLAMA_MAX_LOADED_MODELS 1</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
EOF

launchctl unload "$plist" 2>/dev/null || true
launchctl load "$plist" 2>/dev/null || true
note "Installed and loaded $plist"
