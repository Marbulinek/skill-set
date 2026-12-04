#!/usr/bin/env python3
"""Inject the plugin's AGENTS.md into each Claude Code or GitHub Copilot session."""

import json
import sys
from pathlib import Path

plugin_root = Path(__file__).resolve().parent.parent
instructions_file = plugin_root / "AGENTS.md"

try:
    instructions = instructions_file.read_text(encoding="utf-8").strip()
except OSError as error:
    # Do not break session startup if the bundled instructions cannot be read.
    instructions = f"SkillSet instructions could not be loaded: {error}"

# Copilot reads a top-level key; Claude Code expects it under hookSpecificOutput.
if "--copilot" in sys.argv:
    output = {"additionalContext": instructions}
else:
    output = {
        "hookSpecificOutput": {
            "hookEventName": "SessionStart",
            "additionalContext": instructions,
        }
    }

print(json.dumps(output))
