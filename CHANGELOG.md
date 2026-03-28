# Changelog

## Latest Changes (2025-12-04)

### Fixed Issues
1. **✅ Fixed typing overwriting text**
   - Switched from `getstr()` to `curses.textpad.Textbox` for proper insert mode
   - Text now types normally instead of overwriting existing characters
   - Default values pre-populate correctly when renaming

2. **✅ Added NAME column to display**
   - Names now show in a dedicated column instead of inline
   - Format: `TIME | PROJECT | NAME | MSGS | MESSAGE`
   - Names show as "-" when not set
   - Named sessions still highlighted in green with ✓ marker

### Display Layout

**New Format:**
```
  TIME       │ PROJECT      │ NAME                 │ MSGS  │ FIRST MESSAGE
  12/04 23:01 │ AI_Tools     │ -                    │   4msg │ I want to create...
✓ 12/03 18:11 │ api          │ api-gif-upload       │  83msg │ /clear
  12/02 21:43 │ api          │ pr-comments          │  11msg │ can you read...
```

**Benefits:**
- Names are immediately visible without selection
- Easier to scan and find named sessions
- More structured, table-like appearance
- Column headers show what each field is

### Technical Changes

- Added `_get_input()` helper method using `curses.textpad.Textbox`
- Updated `_draw_sessions()` to include NAME column
- Updated `_draw_header()` to show column headers
- Adjusted column widths to fit name display

## Previous Features

### Interactive TUI Mode
- Full-screen terminal browser
- Keyboard shortcuts for all actions
- Color-coded display
- Vim-style navigation

### History Integration
- Reads Claude Code's native `~/.claude/history.jsonl`
- Shows all sessions with metadata
- No manual session ID copying needed

### Pretty Naming
- Name sessions with descriptions
- Resume by name instead of UUID
- Rename and delete names easily
