#!/usr/bin/env bash
# Links marili-code-agent plugin files into a project's .cursor directory.
# Usage: ./link-to-project.sh /path/to/your/project

set -euo pipefail

PLUGIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-}"

if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 /path/to/project"
  exit 1
fi

if [[ ! -d "$TARGET" ]]; then
  echo "Error: Target directory does not exist: $TARGET"
  exit 1
fi

CURSOR_DIR="$TARGET/.cursor"
mkdir -p "$CURSOR_DIR/rules"

# Symlink rules (project-level override; user-level plugin still applies globally)
for rule in "$PLUGIN_DIR/rules/"*.mdc; do
  name="$(basename "$rule")"
  ln -sf "$rule" "$CURSOR_DIR/rules/$name"
  echo "Linked rule: $name"
done

echo ""
echo "Done. Project rules linked at $CURSOR_DIR/rules/"
echo "Note: Agent and /init command load from ~/.cursor/plugins/local/marili-code-agent/"
echo "Run /init in Cursor to initialize project decisions."
