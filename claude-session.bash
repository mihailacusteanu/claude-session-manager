# Claude Session Manager - Shell Integration (Bash)
# Source this from your ~/.bashrc:
#   source ~/Documents/AI_Tools/claude_session/claude-session.bash

# Path to the session manager script (auto-detect from this file's location)
if [[ -z "$CLAUDE_SESSION_MANAGER" ]]; then
    CLAUDE_SESSION_MANAGER="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/claude-session-manager"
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
        echo "Resuming session alias '$2' -> $session_id"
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
  local description="${*:2}"

  if [[ -z "$name" ]]; then
    echo "Usage: save_claude_session <name> [description]"
    echo "  Example: save_claude_session pr-1234 \"Working on user settings PR\""
    return 1
  fi

  echo "To save a session, add it explicitly:"
  echo "   claude_session add $name <session-id> \"$description\""
  echo "   You can copy a session-id from your session manager UI/history."
}

# Completion function for bash
_claude_session_completion() {
    local cur prev commands
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"

    commands="add list ls resume r remove rm rename mv history h name n browse b i"

    if [[ $COMP_CWORD -eq 1 ]]; then
        COMPREPLY=( $(compgen -W "$commands" -- "$cur") )
        return 0
    fi

    if [[ $COMP_CWORD -eq 2 ]]; then
        case "$prev" in
            resume|r|remove|rm|rename|mv)
                local sessions=""
                if [[ -f "$HOME/.claude_session_aliases.json" ]]; then
                    sessions=$(python3 -c "
import json, os
p = os.path.expanduser('~/.claude_session_aliases.json')
try:
    data = json.load(open(p))
    print(' '.join(sorted(data.keys())))
except Exception:
    pass
" 2>/dev/null)
                fi
                COMPREPLY=( $(compgen -W "$sessions" -- "$cur") )
                return 0
                ;;
        esac
    fi
}

complete -F _claude_session_completion claude_session
complete -F _claude_session_completion cs

# Mark as loaded (silently)
export CLAUDE_SESSION_LOADED=1
