#!/usr/bin/env python3
"""
Test script to demonstrate the SESSION ID column display
"""
import json
import os
from pathlib import Path
from datetime import datetime

def read_history():
    """Read Claude history and show sample display"""
    history_file = Path.home() / ".claude" / "history.jsonl"

    if not history_file.exists():
        print("No history file found")
        return

    sessions = {}

    with open(history_file, 'r') as f:
        for line in f:
            if not line.strip():
                continue

            entry = json.loads(line)
            session_id = entry.get("sessionId", "")
            project = entry.get("project", "")
            display = entry.get("display", "")
            timestamp = entry.get("timestamp", 0)

            if session_id:
                if session_id not in sessions:
                    sessions[session_id] = {
                        "count": 0,
                        "first_msg": display,
                        "last_msg": display,
                        "timestamp": timestamp,
                        "project": project
                    }

                sessions[session_id]["count"] += 1
                sessions[session_id]["last_msg"] = display
                sessions[session_id]["timestamp"] = max(sessions[session_id]["timestamp"], timestamp)

    # Load aliases (new JSON format with metadata)
    alias_file = Path.home() / ".claude_session_aliases.json"
    aliases = {}

    if alias_file.exists():
        with open(alias_file, 'r') as f:
            data = json.load(f)
            # New format: {alias_name: {session_id: ..., description: ...}}
            for alias_name, info in data.items():
                if isinstance(info, dict) and "session_id" in info:
                    aliases[info["session_id"]] = alias_name

    # Sort by timestamp descending
    sorted_sessions = sorted(sessions.items(), key=lambda x: x[1]["timestamp"], reverse=True)

    print("=" * 120)
    print("Claude Session Manager - Interactive Browser TEST OUTPUT")
    print("=" * 120)
    print()
    print("  TIME       │ PROJECT      │ NAME                 │ SESSION ID       │ MSGS  │ MESSAGE")
    print("─" * 120)

    for i, (session_id, data) in enumerate(sorted_sessions[:10]):
        ts = datetime.fromtimestamp(data["timestamp"] / 1000).strftime("%H:%M %m/%d")
        project_name = Path(data["project"]).name if data["project"] else "unknown"
        first_msg = data["first_msg"][:25].replace("\n", " ")
        msg_count = data["count"]

        # Check if named (aliases dict is now session_id -> alias_name)
        named_as = aliases.get(session_id)

        marker = "✓" if named_as else " "
        name_display = named_as[:20] if named_as else "-"
        session_id_short = session_id[:16]  # Show first 16 chars

        # Highlight if selected (simulate first item selected)
        if i == 0:
            print(f"▶{marker} {ts} │ {project_name:12} │ {name_display:20} │ {session_id_short:16} │ {msg_count:3}msg │ {first_msg}")
        else:
            print(f" {marker} {ts} │ {project_name:12} │ {name_display:20} │ {session_id_short:16} │ {msg_count:3}msg │ {first_msg}")

    print("─" * 120)
    print()
    print("KEYBOARD SHORTCUTS:")
    print("  ↑↓ / j k    Navigate sessions")
    print("  r / Enter   Resume selected session")
    print("  n           Name/rename session")
    print("  d           Delete session name")
    print("  c           Copy session ID to clipboard")
    print("  q           Quit")
    print()
    print("✓ = Named session")
    print("▶ = Currently selected")
    print()

if __name__ == "__main__":
    read_history()
