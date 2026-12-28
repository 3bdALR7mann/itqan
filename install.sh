#!/bin/sh
# Installs the itqan skill for Claude Code, Codex and Antigravity.
# Usage: ./install.sh [claude|agents|all]
#   claude  ~/.claude/skills   (Claude Code)
#   agents  ~/.agents/skills   (Codex and Antigravity)
set -eu

src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)/skills/itqan
target=${1:-all}

[ -f "$src/SKILL.md" ] || { echo "error: $src/SKILL.md not found" >&2; exit 1; }

install_to() {
    dest=$1/itqan
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        # Only replace a previous copy of this same skill.
        if [ -L "$dest" ] || ! grep -q '^name: itqan$' "$dest/SKILL.md" 2>/dev/null; then
            echo "error: $dest exists and is not an itqan copy; left unchanged" >&2
            exit 1
        fi
        rm -rf "$dest"
    fi
    mkdir -p "$1"
    cp -R "$src" "$dest"
    echo "installed: $dest"
}

case $target in
    claude) install_to "$HOME/.claude/skills" ;;
    agents) install_to "$HOME/.agents/skills" ;;
    all)
        install_to "$HOME/.claude/skills"
        install_to "$HOME/.agents/skills"
        ;;
    *) echo "usage: ./install.sh [claude|agents|all]" >&2; exit 2 ;;
esac

echo "Open a new session to load the skill."
