#!/usr/bin/env bash
set -euo pipefail

# install_interpret_curl_in_opencode.sh
# Installs the interpret-curl CLI and the interpret-curl skill for an existing OpenCode setup.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="interpret-curl"
SKILL_SRC="$SCRIPT_DIR/SKILL.md"
BIN_SRC="$SCRIPT_DIR/bin/interpret-curl"

# Defaults (can be overridden by env vars / flags)
BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
# Primary OpenCode skills location (used by OpenCode setups that read from ~/.config/opencode/skills)
OPENCODE_SKILL_DIR="${OPENCODE_SKILL_DIR:-$HOME/.config/opencode/skills/$SKILL_NAME}"
# Compatibility location (Claude/OpenCode-compatible skills directory)
CLAUDE_SKILL_DIR="${CLAUDE_SKILL_DIR:-$HOME/.claude/skills/$SKILL_NAME}"
INSTALL_CLAUDE_COMPAT="${INSTALL_CLAUDE_COMPAT:-1}"

usage() {
  cat <<'EOF'
Usage: ./install_interpret_curl_in_opencode.sh [options]

Installs:
  - CLI:   interpret-curl (bash script)
  - Skill: SKILL.md for OpenCode (and optional Claude-compatible location)

Options:
  --bin-dir DIR             Install CLI here (default: ~/.local/bin)
  --opencode-skill-dir DIR  Install skill here (default: ~/.config/opencode/skills/interpret-curl)
  --claude-skill-dir DIR    Compatibility skill dir (default: ~/.claude/skills/interpret-curl)
  --no-claude-compat        Do not install the compatibility copy
  -h, --help                Show help

Environment overrides:
  BIN_DIR, OPENCODE_SKILL_DIR, CLAUDE_SKILL_DIR, INSTALL_CLAUDE_COMPAT=0/1
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --bin-dir) BIN_DIR="$2"; shift 2 ;;
    --opencode-skill-dir) OPENCODE_SKILL_DIR="$2"; shift 2 ;;
    --claude-skill-dir) CLAUDE_SKILL_DIR="$2"; shift 2 ;;
    --no-claude-compat) INSTALL_CLAUDE_COMPAT="0"; shift 1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ ! -f "$SKILL_SRC" ]]; then
  echo "Error: SKILL.md not found at $SKILL_SRC" >&2
  exit 1
fi
if [[ ! -f "$BIN_SRC" ]]; then
  echo "Error: bin/interpret-curl not found at $BIN_SRC" >&2
  exit 1
fi

echo "==> Installing interpret-curl CLI to: $BIN_DIR"
mkdir -p "$BIN_DIR"
install -m 0755 "$BIN_SRC" "$BIN_DIR/interpret-curl"
if [[ -f "$SCRIPT_DIR/bin/interpret-curl-bigpickle" ]]; then
  install -m 0755 "$SCRIPT_DIR/bin/interpret-curl-bigpickle" "$BIN_DIR/interpret-curl-bigpickle"
fi

echo "==> Installing OpenCode skill to: $OPENCODE_SKILL_DIR"
mkdir -p "$OPENCODE_SKILL_DIR"
install -m 0644 "$SKILL_SRC" "$OPENCODE_SKILL_DIR/SKILL.md"

if [[ "$INSTALL_CLAUDE_COMPAT" == "1" ]]; then
  echo "==> Installing compatibility skill copy to: $CLAUDE_SKILL_DIR"
  mkdir -p "$CLAUDE_SKILL_DIR"
  install -m 0644 "$SKILL_SRC" "$CLAUDE_SKILL_DIR/SKILL.md"
fi

echo
echo "Installation complete."
echo
echo "Checks:"
if command -v curl >/dev/null 2>&1; then
  echo "  [ok] curl found: $(command -v curl)"
else
  echo "  [missing] curl not found. Install it (e.g. sudo apt-get install curl)."
fi
if command -v jq >/dev/null 2>&1; then
  echo "  [ok] jq found: $(command -v jq)"
else
  echo "  [missing] jq not found. Install it (e.g. sudo apt-get install jq)."
fi

case ":$PATH:" in
  *":$BIN_DIR:"*) echo "  [ok] $BIN_DIR is in PATH" ;;
  *)
    echo "  [note] $BIN_DIR is not in PATH."
    echo "         Add this line to your shell config (~/.bashrc or ~/.zshrc):"
    echo "         export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac

echo
echo "Try:"
echo "  interpret-curl --cui 14399840"
echo
echo "Skill installed at:"
echo "  $OPENCODE_SKILL_DIR/SKILL.md"
if [[ "$INSTALL_CLAUDE_COMPAT" == "1" ]]; then
  echo "  $CLAUDE_SKILL_DIR/SKILL.md (compatibility copy)"
fi
