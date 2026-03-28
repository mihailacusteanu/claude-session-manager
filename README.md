# Claude Session Manager 🚀

A powerful CLI tool for managing Claude Code sessions with pretty names and easy resumption.

## Quick Installation

```bash
git clone https://github.com/yourusername/claude-session-manager.git
cd claude-session-manager
./install-claude-session.sh
source ~/.zshrc   # or: source ~/.bashrc
```

Works on **macOS** (zsh) and **Linux** (bash/zsh). The install script auto-detects your OS and shell.

## Quick Usage

```bash
# Interactive browser (just type cs!)
cs

# This opens a full-screen TUI where you can:
# - Browse sessions with arrow keys
# - Press 'n' to name sessions
# - Press 'r' or Enter to resume
# - Press '?' for help
```

**Or use command-line mode:**
```bash
cs history        # View history
cs name           # Name a session
cs list           # List named sessions
cs r my-session   # Resume by name
```

## Documentation

- **Quick Start Guide**: `cat QUICKSTART.md` or [view online](./QUICKSTART.md)
- **Full Documentation**: `cat claude-session-README.md` or [view online](./claude-session-README.md)

## What's Included

- `claude-session-manager` - Main Python CLI tool
- `claude-session.zsh` - Shell integration for zsh (macOS)
- `claude-session.bash` - Shell integration for bash (Linux)
- `install-claude-session.sh` - Cross-platform installation script
- `claude-session-README.md` - Complete documentation
- `QUICKSTART.md` - Get started in 2 minutes

## Features

✅ **Full Interactive TUI** - Browse sessions with keyboard shortcuts!
✅ **Reads Claude's native history** - No manual session ID copying!
✅ **Interactive naming** - Name sessions with a single keypress (`n`)
✅ **Quick resume** - Press `r` or Enter to resume any session
✅ **Vim-style navigation** - Use j/k or arrow keys
✅ Pretty names and descriptions
✅ Color-coded display (named sessions in green)
✅ Copy session IDs to clipboard (`c`)
✅ Quick aliases (cs, csl, csr, csa)
✅ Tab completion
✅ Seamless integration with Claude Code

## Commands Overview

| Command | Alias | Description |
|---------|-------|-------------|
| `claude_session` | `cs` | **Interactive browser (DEFAULT)** |
| `claude_session browse` | `cs b`, `cs i` | Interactive browser (explicit) |
| `claude_session history` | `cs h` | View Claude's session history |
| `claude_session name` | `cs n` | Name a session (simple mode) |
| `claude_session list` | `csl` | List all named sessions |
| `claude_session resume <name>` | `cs r <name>` | Resume by name |
| `claude_session add` | `csa` | Add new session manually |
| `claude_session remove` | - | Remove session |
| `claude_session rename` | - | Rename session |

## Example Workflow

### Interactive Mode (Recommended)
```bash
# 1. Work with Claude
claude
# ... do your work ...

# 2. Open interactive browser
cs

# 3. Use keyboard shortcuts
#    ↑↓ to navigate
#    'n' to name session
#    'r' to resume session
#    'q' to quit
```

### Command-Line Mode
```bash
# 1. View your recent sessions
cs history

# 2. Name a session
cs name

# 3. Resume later by name
cs r my-work

# 4. List all named sessions
csl
```

## Support

- Questions? Check `QUICKSTART.md`
- Issues? Check `claude-session-README.md`
- Still stuck? Run `cs --help`

Happy coding! 🎉
