#!/usr/bin/env bash
# Applies the Rex.app settings (Settings window) stored in the
# com.superlogical.rex macOS defaults domain. Quit Rex before running it.
set -euo pipefail

domain=com.superlogical.rex

write() { defaults write "$domain" "$@"; }

# interface
write Workspace.paneDensity -string compact
write Workspace.sidebarTextPointSize -int 15
write Workspace.animationStyle -string snappy

# terminal
write Workspace.terminalFontName -string "OpenMono Nerd"
write Workspace.terminalFontPointSize -int 24
write Workspace.terminalCopyOnSelect -bool true
write Workspace.terminalCursorStyle -string block
write Workspace.terminalCursorStyleForced -bool true

echo "Rex settings applied."
