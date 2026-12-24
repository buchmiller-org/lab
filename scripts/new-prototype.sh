#!/usr/bin/env bash
set -euo pipefail

# Scaffolds a new Lab prototype from .templates/prototype/

if [ -z "${1:-}" ]; then
  echo "Usage: $0 <prototype-name>"
  echo "Example: $0 physics-rope"
  exit 1
fi

NAME="$1"

if [[ ! "$NAME" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Error: Prototype name must be kebab-case (e.g. 'physics-rope', 'orbit-sim')."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

TEMPLATE_DIR="$REPO_ROOT/.templates/prototype"
TARGET_DIR="$REPO_ROOT/$NAME"

if [ ! -d "$TEMPLATE_DIR" ]; then
  echo "Error: Template directory not found at $TEMPLATE_DIR"
  exit 1
fi

if [ -e "$TARGET_DIR" ]; then
  echo "Error: Target directory $TARGET_DIR already exists."
  exit 1
fi

TITLE=$(python3 -c "import sys; print(' '.join(w.capitalize() for w in sys.argv[1].split('-')))" "$NAME")

echo "Scaffolding prototype '$TITLE' into $NAME/ ..."
cp -r "$TEMPLATE_DIR" "$TARGET_DIR"

find "$TARGET_DIR" -type f \( -name "*.html" -o -name "*.css" -o -name "*.js" \) -exec sed -i "s/Prototype Title/$TITLE/g" {} +

echo "✓ Created $NAME/ from template"
echo ""
echo "Remaining steps:"
echo "1. Build your experiment in $NAME/"
echo "2. Register a card in index.html"
echo "3. Run: python3 scripts/check.py"
