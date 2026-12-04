#!/usr/bin/env python3
"""Inject the plugin's AGENTS.md into each Claude Code session."""

import json
import os
from pathlib import Path

plugin_root = Path(os.environ["CLAUDE_PLUGIN_ROOT"])
instructions_file = plugin_root / "AGENTS.md"

try:
    instructions = instructions_file.read_text(encoding="utf-8").strip()
except OSError as error:
    # Do not break session startup if the bundled instructions cannot be read.
    instructions = f"SkillSet instructions could not be loaded: {error}"

print(
    json.dumps(
        {
            "hookSpecificOutput": {
                "hookEventName": "SessionStart",
                "additionalContext": instructions,
            }
        }
    )
)
