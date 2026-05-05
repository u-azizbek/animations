#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
# compile.sh — build any Beamer slide deck
# Usage:  bash compile.sh <topic>
# Example: bash compile.sh derivatives
# ─────────────────────────────────────────────────────────────────────────────
set -e

TOPIC="${1:-}"

if [[ -z "$TOPIC" ]]; then
  echo "Usage: bash compile.sh <topic>"
  echo "Available topics:"
  for d in slides/*/; do echo "  - $(basename "$d")"; done
  exit 1
fi

SRC="slides/$TOPIC/main.tex"
BUILD_DIR="slides/$TOPIC/build"
OUT_DIR="slides/$TOPIC/out"

if [[ ! -f "$SRC" ]]; then
  echo "Error: '$SRC' not found."
  exit 1
fi

mkdir -p "$BUILD_DIR" "$OUT_DIR"

# Run pdflatex from inside the topic folder so relative paths
# (images, etc.) resolve correctly against the .tex file's directory.
echo "▶ Compiling '$TOPIC' (pass 1)..."
(cd "slides/$TOPIC" && pdflatex -interaction=nonstopmode \
         -output-directory build \
         main.tex) > /dev/null

echo "▶ Compiling '$TOPIC' (pass 2 — resolving references)..."
(cd "slides/$TOPIC" && pdflatex -interaction=nonstopmode \
         -output-directory build \
         main.tex) > /dev/null

cp "$BUILD_DIR/main.pdf" "$OUT_DIR/main.pdf"

echo "✅  Done!  PDF → $OUT_DIR/main.pdf"

# Auto-open the PDF
if command -v open &>/dev/null; then
  open "$OUT_DIR/main.pdf"          # macOS
elif command -v xdg-open &>/dev/null; then
  xdg-open "$OUT_DIR/main.pdf"      # Linux
fi
