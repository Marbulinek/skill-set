#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_HOME="${HOME}/.claude"
SKILLS_TARGET="$CLAUDE_HOME/skills"
PLUGIN_NAME="skillSet"
PLUGIN_SOURCE="$REPO_DIR"
PLUGIN_TARGET="$SKILLS_TARGET/$PLUGIN_NAME"
BACKUP_TARGET="$CLAUDE_HOME/skillset-backups"
LEGACY_SKILLS=(angular-developer code-simplicity code-review safe-refactoring)
START_MARKER="<!-- skillset-personal-engineering:start -->"
END_MARKER="<!-- skillset-personal-engineering:end -->"
LEGACY_AGENTS="$HOME/AGENTS.md"

if [[ ! -f "$PLUGIN_SOURCE/.claude-plugin/plugin.json" ]]; then
  echo "Error: .claude-plugin/plugin.json is missing from $PLUGIN_SOURCE" >&2
  exit 1
fi

mkdir -p "$SKILLS_TARGET" "$CLAUDE_HOME"

# Back up and remove the previous standalone skills to avoid duplicate,
# unnamespaced entries after the plugin is installed.
for skill_name in "${LEGACY_SKILLS[@]}"; do
  legacy_target="$SKILLS_TARGET/$skill_name"
  if [[ -d "$legacy_target" && "$legacy_target" != "$PLUGIN_TARGET" ]]; then
    mkdir -p "$BACKUP_TARGET"
    backup="$BACKUP_TARGET/legacy-$skill_name.$(date +%Y%m%d%H%M%S)"
    echo "Backing up previous standalone skill: $legacy_target -> $backup"
    cp -a "$legacy_target" "$backup"
    rm -rf "$legacy_target"
  fi
done

# Back up the previously installed plugin directory before replacing it.
if [[ -e "$PLUGIN_TARGET" ]]; then
  mkdir -p "$BACKUP_TARGET"
  backup="$BACKUP_TARGET/$PLUGIN_NAME.$(date +%Y%m%d%H%M%S)"
  echo "Backing up existing plugin: $PLUGIN_TARGET -> $backup"
  cp -a "$PLUGIN_TARGET" "$backup"
  rm -rf "$PLUGIN_TARGET"
fi

# Install the complete plugin under the personal skills directory.
mkdir -p "$PLUGIN_TARGET"
cp -a "$PLUGIN_SOURCE/.claude-plugin" "$PLUGIN_TARGET/"
cp -a "$PLUGIN_SOURCE/skills" "$PLUGIN_TARGET/"
cp -a "$PLUGIN_SOURCE/hooks" "$PLUGIN_TARGET/"
cp -a "$PLUGIN_SOURCE/AGENTS.md" "$PLUGIN_TARGET/"

echo "Installed Claude Code plugin: $PLUGIN_NAME"
echo "Plugin directory: $PLUGIN_TARGET"

# Remove only the old SkillSet-managed block from ~/AGENTS.md. The plugin now
# injects its bundled AGENTS.md at SessionStart; preserve all other user text.
if [[ -f "$LEGACY_AGENTS" ]]; then
  tmp_file="$(mktemp)"
  awk -v start="$START_MARKER" -v end="$END_MARKER" '
    $0 == start { skip=1; next }
    $0 == end { skip=0; next }
    !skip { print }
  ' "$LEGACY_AGENTS" > "$tmp_file"
  if [[ -s "$tmp_file" ]]; then
    cat "$tmp_file" > "$LEGACY_AGENTS"
  else
    rm -f "$LEGACY_AGENTS"
  fi
  rm -f "$tmp_file"
fi

echo
echo "The plugin will load automatically in the next Claude Code session."
echo "Restart Claude Code, then run /plugin and check the Installed tab."
echo "The skills should be available as:"
for skill_name in "${LEGACY_SKILLS[@]}"; do
  echo "  /$PLUGIN_NAME:$skill_name"
done
