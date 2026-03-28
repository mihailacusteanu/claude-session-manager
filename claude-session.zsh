#!/usr/bin/env zsh
# Claude Session Manager - Shell Integration
# Source this from your ~/.zshrc:
#   source ~/Documents/AI_Tools/claude_session/claude-session.zsh

# Path to the session manager script (auto-detect from this file's location)
if [[ -z "$CLAUDE_SESSION_MANAGER" ]]; then
    CLAUDE_SESSION_MANAGER="${0:A:h}/claude-session-manager"
fi

# Main command aliases
alias claude_session="$CLAUDE_SESSION_MANAGER"
alias cs="$CLAUDE_SESSION_MANAGER"  # Short alias

# Quick aliases for common operations
alias csl="$CLAUDE_SESSION_MANAGER list"        # List sessions
alias csr="$CLAUDE_SESSION_MANAGER resume"      # Resume session (interactive)
alias csa="$CLAUDE_SESSION_MANAGER add"         # Add session

# Optional wrapper that supports session-name aliases for `--resume` WITHOUT
# overriding the real `claude` executable.
# Usage:
#   claudea --resume <pretty-name>
#   claudea --resume <uuid>
claudea() {
  if [[ "$1" == "--resume" && -n "$2" ]]; then
    # If argument is not a UUID, treat it as a pretty name and resolve to UUID
    if [[ ! "$2" =~ ^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$ ]]; then
      local session_id
      session_id=$("$CLAUDE_SESSION_MANAGER" resume "$2" --get-id 2>/dev/null)
      if [[ -n "$session_id" ]]; then
        echo "🔁 Resuming session alias '$2' → $session_id"
        shift 2
        command claude --resume "$session_id" "$@"
        return
      fi
    fi
  fi

  # Default behavior
  command claude "$@"
}

# Function to quickly save the current/last session
# Usage: save_claude_session <name> [description]
save_claude_session() {
  local name="$1"
  local description="${@:2}"

  if [[ -z "$name" ]]; then
    echo "❌ Usage: save_claude_session <name> [description]"
    echo "➡️  Example: save_claude_session pr-1234 \"Working on user settings PR\""
    return 1
  fi

  echo "💡 To save a session, add it explicitly:"
  echo "   claude_session add $name <session-id> \"$description\""
  echo "   You can copy a session-id from your session manager UI/history."
}

# Completion function for zsh
_claude_session_completion() {
  local -a commands
  commands=(
    'add:Add a new session'
    'list:List all sessions'
    'ls:List all sessions'
    'resume:Resume a session'
    'r:Resume a session'
    'remove:Remove a session'
    'rm:Remove a session'
    'rename:Rename a session'
    'mv:Rename a session'
    'history:Show Claude history'
    'h:Show Claude history'
    'name:Interactively name from history'
    'n:Interactively name from history'
    'browse:Interactive browser (TUI)'
    'b:Interactive browser (TUI)'
    'i:Interactive browser (TUI)'
  )

  local -a sessions
  if [[ -f "$HOME/.claude_session_aliases.json" ]]; then
    sessions=( ${(f)"$(python3 - <<'PY'
import json, os
p = os.path.expanduser('~/.claude_session_aliases.json')
try:
    data = json.load(open(p))
    print('\n'.join(sorted(data.keys())))
except Exception:
    pass
PY
)"} )
  fi

  if (( CURRENT == 2 )); then
    _describe 'command' commands
  elif (( CURRENT == 3 )); then
    case "$words[2]" in
      resume|r|remove|rm|rename|mv)
        _describe 'session' sessions
        ;;
    esac
  fi
}

# Register completion only if zsh completion is initialized
# (prevents: "command not found: compdef")
if typeset -f compdef >/dev/null 2>&1; then
  compdef _claude_session_completion claude_session
  compdef _claude_session_completion cs
fi

# Mark as loaded (silently)
export CLAUDE_SESSION_LOADED=1

