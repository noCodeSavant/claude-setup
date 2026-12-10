#!/usr/bin/env bash
# New-machine setup (WSL Ubuntu). Run after: git clone ... ~/.claude
set -euo pipefail
sudo apt-get update -qq && sudo apt-get install -y -qq fzf jq git curl
mkdir -p ~/.local/bin && ln -sf ~/.claude/bin/ccs ~/.local/bin/ccs
line='[ -f ~/.claude/machine/bashrc.sh ] && . ~/.claude/machine/bashrc.sh'
grep -qF "$line" ~/.bashrc || echo "$line" >> ~/.bashrc

# WSL memory cap + auto reclaim (edit memory= for the machine: ~60% of RAM)
win_home=$(wslpath "$(cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')")
[ -f "$win_home/.wslconfig" ] || cp ~/.claude/machine/wslconfig "$win_home/.wslconfig"

# Global auto-memory (project dir name follows $HOME)
mem=~/.claude/projects/$(echo "$HOME" | tr '/' '-')/memory
mkdir -p "$mem" && cp -n ~/.claude/machine/memory/*.md "$mem/"

# MCP servers without secrets; the rest need keys (see README)
claude mcp add -s user --transport http notion https://mcp.notion.com/mcp || true

echo "Done. Next: claude setup-token (see README), Windows Terminal profile in machine/windows-terminal-profile.json, wsl --shutdown."
