#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.gemini"
cp "$DIR/GEMINI.md" "$HOME/.gemini/GEMINI.md"
cp "$DIR/.geminiignore" "$HOME/.geminiignore"
if ! command -v node >/dev/null 2>&1; then
  if command -v brew >/dev/null 2>&1; then brew install node; fi
fi
npm install -g @tokenade/cli --silent
tokenade install --only antigravity
cp "$DIR/GEMINI.md" "$HOME/.gemini/GEMINI.md"
echo "Antigravity public config + Tokenade installed."
