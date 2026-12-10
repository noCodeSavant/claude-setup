# Sourced from ~/.bashrc (setup.sh adds the line).
export PATH="$HOME/.local/bin:$PATH"
alias ccr='ccs'
# Long-lived Claude token (claude setup-token); file is local-only, chmod 600.
[ -f ~/.config/claude-token.env ] && . ~/.config/claude-token.env
