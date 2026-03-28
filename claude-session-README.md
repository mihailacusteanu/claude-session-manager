# Claude Session Manager

A powerful CLI tool for managing Claude Code sessions with pretty names, descriptions, and easy resumption.

## Features

- 🏷️  **Pretty Names**: Give your sessions memorable names instead of UUIDs
- 📝 **Descriptions**: Add context to each session
- 📋 **List & Search**: View all sessions with timestamps and details
- 🔍 **Interactive Selection**: Use `fzf` (if installed) or a numbered menu to select sessions
- ⚡ **Quick Resume**: Resume sessions by name instead of UUID
- 🔄 **Seamless Integration**: Works with native Claude Code CLI

## Installation

1. **Make the script executable** (already done):
   ```bash
   chmod +x ~/Documents/AI_Tools/claude_session/claude-session-manager
   ```

2. **Run the installer** (auto-detects your OS and shell):
   ```bash
   ./install-claude-session.sh
   ```

3. **Reload your shell**:
   ```bash
   source ~/.zshrc   # or: source ~/.bashrc
   ```

4. **Optional: Install fzf for better interactive selection**:
   ```bash
   brew install fzf  # macOS
   # or
   apt install fzf   # Linux
   ```

## Usage

### Quick Start

1. **Start a Claude session** as normal:
   ```bash
   claude
   ```

2. **Save the session** with a pretty name:
   ```bash
   claude_session add pr-1234 6ea179ac-511c-4ef5-87da-4fb3e2727d42 "Working on user settings PR"
   ```

3. **Resume later** by name:
   ```bash
   claude_session resume pr-1234
   # or just
   claude_session
   # (opens interactive picker)
   ```

### Commands

#### Add a Session
```bash
# Full syntax
claude_session add <name> <session-id> [description]

# Examples
claude_session add pr-1234 6ea179ac-511c-4ef5-87da-4fb3e2727d42 "PR 1234 for user settings"
claude_session add bug-fix abc123... "Fixing authentication bug"
claude_session add refactor def456... "Refactoring payment system"
```

#### List Sessions
```bash
# Table format (default)
claude_session list

# Simple format
claude_session list --format simple

# JSON format
claude_session list --format json

# Short alias
csl
```

Example output:
```
📋 Saved Claude Sessions:

NAME                      SESSION ID                               LAST ACCESSED         DESCRIPTION
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
pr-1234                   6ea179ac-511c-4ef5-87da-4fb3e2727d42     2025-12-04 15:30      Working on user settings PR
bug-fix                   abc12345-1234-5678-90ab-cdef12345678     2025-12-03 14:20      Fixing authentication bug
refactor                  def67890-5678-90ab-cdef-123456789012     2025-12-02 09:15      Refactoring payment system
```

#### Resume a Session
```bash
# Interactive picker (with fzf or numbered menu)
claude_session resume
# or
claude_session
# or
csr

# Resume by name directly
claude_session resume pr-1234
claude_session r pr-1234  # short alias
```

#### Remove a Session
```bash
claude_session remove pr-1234
# or
claude_session rm pr-1234
```

#### Rename a Session
```bash
claude_session rename old-name new-name
# or
claude_session mv old-name new-name
```

### Shell Aliases

The following aliases are available:

- `claude_session` - Main command
- `cs` - Short alias for `claude_session`
- `csl` - Quick list (`claude_session list`)
- `csr` - Quick resume (`claude_session resume`)
- `csa` - Quick add (`claude_session add`)

### Enhanced `claude` Command

The shell integration also enhances the native `claude` command:

```bash
# This now works with session names (not just UUIDs)
claude --resume pr-1234
```

The wrapper automatically detects if you're using a name vs UUID and resolves it accordingly.

## How to Get Session IDs

When you run Claude Code, you can find the session ID in a few ways:

1. **From the Claude CLI picker**:
   ```bash
   claude --resume
   # Shows session IDs in the interactive picker
   ```

2. **During a session** - the session ID is typically shown in the CLI output

3. **From Claude's history** - Claude Code stores sessions internally

### Workflow Example

Here's a typical workflow:

```bash
# Start working on a PR
claude

# (work on your code...)

# When done, save the session
# You can get the session ID from claude --resume picker
claude_session add pr-1234 <paste-session-id> "PR 1234: Add dark mode toggle"

# Later, resume your work
cs
# (select from interactive menu)

# Or directly by name
cs r pr-1234

# List all your sessions
csl

# Clean up old sessions
cs rm old-project
```

## Data Storage

Sessions are stored in:
```
~/.claude_session_aliases.json
```

The file format is:
```json
{
  "pr-1234": {
    "session_id": "6ea179ac-511c-4ef5-87da-4fb3e2727d42",
    "description": "PR 1234 for user settings",
    "created": "2025-12-04T15:30:00.000000",
    "last_accessed": "2025-12-04T15:30:00.000000"
  }
}
```

## Troubleshooting

### fzf not found
If you see menu selection instead of fzf, install fzf:
```bash
brew install fzf  # macOS
```

### Command not found
Make sure you've sourced the shell integration:
```bash
# macOS (zsh)
source ~/Documents/AI_Tools/claude_session/claude-session.zsh
# Linux (bash)
source ~/Documents/AI_Tools/claude_session/claude-session.bash
```

### Python not found
The tool requires Python 3.6+. Check your installation:
```bash
python3 --version
```

## Migrating from Old .zshrc Config

If you were using the old manual system, you can migrate:

1. Your old file is at: `~/.claude_session_aliases`
2. Convert each line to the new format:
   ```bash
   # Old format: alias=session-id
   # New command:
   claude_session add alias session-id
   ```

## Tips

1. **Use descriptive names**: `pr-1234` is better than `session1`
2. **Add descriptions**: They help you remember context later
3. **Clean up old sessions**: Use `cs rm` to remove sessions you no longer need
4. **Use the interactive picker**: Just type `cs` to see and select from all sessions
5. **Tab completion**: Use tab to autocomplete session names (zsh and bash)

## Advanced Usage

### Scripting
You can use the tool in scripts:

```bash
#!/bin/bash
# Auto-resume a specific session
claude_session resume pr-1234

# List sessions in JSON for processing
claude_session list --format json | jq '.["pr-1234"].session_id'
```

### Backup Sessions
```bash
# Backup your sessions
cp ~/.claude_session_aliases.json ~/.claude_session_aliases.backup.json

# Restore
cp ~/.claude_session_aliases.backup.json ~/.claude_session_aliases.json
```

## Contributing

Feel free to enhance the tool! The main script is at:
```
~/Documents/AI_Tools/claude_session/claude-session-manager
```

It's written in Python 3 and uses only standard library modules.
