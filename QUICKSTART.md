# Claude Session Manager - Quick Start

Get up and running in 2 minutes! 🚀

## Installation

```bash
git clone https://github.com/yourusername/claude-session-manager.git
cd claude-session-manager
./install-claude-session.sh
source ~/.zshrc   # or: source ~/.bashrc
```

Works on **macOS** (zsh) and **Linux** (bash/zsh).

## Your First Session

### 🎯 BEST: Interactive Browser (Super Easy!)

```bash
# Just type cs - that's it!
cs

# Now use:
# - Arrow keys to navigate
# - 'n' to name a session
# - 'r' or Enter to resume
# - '?' for help
# - 'q' to quit
```

This opens a full-screen interactive TUI where you can:
- **Browse** all your Claude sessions
- **Navigate** with arrow keys or vim keys (j/k)
- **Name** sessions by pressing `n`
- **Resume** sessions by pressing `r` or Enter
- **Delete** names with `d`
- **Copy** session IDs with `c`

### Alternative: Simple Way

```bash
# 1. View your Claude sessions
cs history

# 2. Interactively name a session
cs name
# Select a session number, give it a name and description

# 3. Resume by name
cs r my-session-name
```

### Manual Way (if you prefer)

### 1. Start Claude Code as usual
```bash
claude
```

### 2. Get your session ID
When you want to save your session, you need its ID. You can find it by:
```bash
# View all your Claude sessions with IDs
cs history
```

The session ID looks like: `6ea179ac-511c-4ef5-87da-4fb3e2727d42`

### 3. Save the session with a pretty name
```bash
claude_session add my-first-session 6ea179ac-511c-4ef5-87da-4fb3e2727d42 "My first saved session"
```

### 4. Resume it later
```bash
# Interactive picker
claude_session

# Or by name
claude_session resume my-first-session

# Or using short alias
cs r my-first-session

# Or even with native claude command
claude --resume my-first-session
```

## Common Commands Cheat Sheet

```bash
# Interactive browser (RECOMMENDED!)
cs               # Full TUI with keyboard shortcuts

# View Claude's session history
cs history       # or: cs h

# Name a session from history (simple mode)
cs name          # or: cs n

# List all named sessions
cs list          # or: csl

# Add a session manually
cs add <name> <session-id> "Description"

# Resume by name (non-interactive)
cs r <name>

# Remove a session name
cs rm <name>

# Rename a session
cs mv <old-name> <new-name>

# Help
cs --help
```

## Interactive Browser Shortcuts

When you run `cs` (interactive mode):

| Key | Action |
|-----|--------|
| `↑`/`k`, `↓`/`j` | Navigate up/down |
| `Page Up`/`Down` | Scroll by page |
| `g` / `G` | Go to top/bottom |
| `r` / `Enter` | Resume session |
| `n` | Name/rename session |
| `d` | Delete session name |
| `c` | Copy session ID |
| `?` | Show help |
| `q` / `ESC` | Quit |
```

## Typical Workflow

### Interactive Workflow (Easiest!)

```bash
# Work with Claude
claude
# ... do your work ...

# Later, manage your sessions
cs                # Opens interactive browser
# Navigate with arrows, press 'n' to name, 'r' to resume!
```

### Command Line Workflow

```bash
# After working on something
cs history        # See all your recent sessions
cs name           # Pick one and give it a name
cs r my-session   # Resume it anytime
```

### Detailed Workflow

```bash
# Day 1: Working on a feature
claude
# ... do your work ...

# Day 2: Name your session after the fact
cs history       # Find yesterday's session
cs name          # Name it "feature-x"

# Day 3: Continue where you left off
cs r feature-x

# Day 4: Check what you were working on
csl              # List all named sessions
cs               # Pick from interactive menu

# Cleanup when done
cs rm feature-x
```

## Tips

1. **Use descriptive names**: `pr-1234`, `bug-auth`, `refactor-api`
2. **Add descriptions**: They help you remember what you were doing
3. **Install fzf**: `brew install fzf` (macOS) or `sudo apt install fzf` (Linux) for better interactive selection
4. **Use tab completion**: Type `cs r <TAB>` to autocomplete session names

## Need Help?

- Full documentation: `cat ~/Documents/AI_Tools/claude_session/claude-session-README.md`
- Command help: `cs --help`
- View your sessions: `csl`

## Pro Tips

### Organizing Sessions by Project
```bash
cs add myapp-feature-auth <id> "MyApp: Authentication feature"
cs add myapp-bug-login <id> "MyApp: Fix login bug"
cs add otherproject-setup <id> "Other Project: Initial setup"
```

### Finding a Specific Session
```bash
# Interactive picker with search (if using fzf)
cs
# Then type to filter: "myapp"

# Or list and grep
csl | grep myapp
```

### Backing Up Your Sessions
```bash
# Backup
cp ~/.claude_session_aliases.json ~/backups/claude-sessions-$(date +%Y%m%d).json

# Restore
cp ~/backups/claude-sessions-20251204.json ~/.claude_session_aliases.json
```

---

That's it! You're ready to manage your Claude Code sessions like a pro! 🎉
