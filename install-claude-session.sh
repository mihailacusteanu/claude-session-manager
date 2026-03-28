#!/usr/bin/env bash
# Installation script for Claude Session Manager
# Works on macOS (zsh) and Linux (bash/zsh)

set -e

echo "Installing Claude Session Manager..."
echo

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Detect OS and shell
OS="$(uname -s)"
USER_SHELL="$(basename "$SHELL")"

# Determine RC file and integration script
case "$USER_SHELL" in
    zsh)
        RC_FILE="$HOME/.zshrc"
        INTEGRATION_FILE="$SCRIPT_DIR/claude-session.zsh"
        ;;
    bash)
        RC_FILE="$HOME/.bashrc"
        INTEGRATION_FILE="$SCRIPT_DIR/claude-session.bash"
        ;;
    *)
        echo "Error: Unsupported shell '$USER_SHELL' (expected bash or zsh)"
        exit 1
        ;;
esac

echo "Detected: $OS / $USER_SHELL"
echo "RC file:  $RC_FILE"
echo

# Paths
SESSION_MANAGER="$SCRIPT_DIR/claude-session-manager"

# Check if Python 3 is available
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is required but not found"
    echo "  macOS:  Python 3 is included with Xcode CLT or brew install python3"
    echo "  Linux:  sudo apt install python3"
    exit 1
fi

echo "Python 3 found: $(python3 --version)"

# Make session manager executable
if [ -f "$SESSION_MANAGER" ]; then
    chmod +x "$SESSION_MANAGER"
    echo "Made claude-session-manager executable"
else
    echo "Error: claude-session-manager not found at $SESSION_MANAGER"
    exit 1
fi

# Make shell integration files readable
chmod +r "$SCRIPT_DIR/claude-session.zsh" "$SCRIPT_DIR/claude-session.bash" 2>/dev/null || true

# Check for clipboard tool on Linux
if [[ "$OS" == "Linux" ]]; then
    if ! command -v xclip &>/dev/null && ! command -v xsel &>/dev/null; then
        echo
        echo "Note: For clipboard support in the TUI, install xclip:"
        echo "  sudo apt install xclip"
    fi
fi

# Check if integration line is already in RC file
INTEGRATION_LINE="source $INTEGRATION_FILE"

if [ -f "$RC_FILE" ]; then
    if grep -qF "$INTEGRATION_LINE" "$RC_FILE"; then
        echo "Shell integration already configured in $RC_FILE"
    else
        echo
        echo "Adding shell integration to $RC_FILE..."
        echo >> "$RC_FILE"
        echo "# Claude Session Manager" >> "$RC_FILE"
        echo "$INTEGRATION_LINE" >> "$RC_FILE"
        echo "Added to $RC_FILE"
    fi
else
    echo "Creating $RC_FILE with integration..."
    echo "# Claude Session Manager" > "$RC_FILE"
    echo "$INTEGRATION_LINE" >> "$RC_FILE"
    echo "Created $RC_FILE"
fi

echo
echo "Installation complete!"
echo
echo "Next steps:"
echo "  1. Reload your shell:"
echo "     source $RC_FILE"
echo
echo "  2. Try it out:"
echo "     cs            # Interactive browser"
echo "     cs --help     # Show help"
echo

# OS-aware fzf suggestion
if ! command -v fzf &>/dev/null; then
    echo "  3. Optional - install fzf for better interactive selection:"
    if [[ "$OS" == "Darwin" ]]; then
        echo "     brew install fzf"
    else
        echo "     sudo apt install fzf"
    fi
    echo
fi

echo "Happy coding!"
