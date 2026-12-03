#!/usr/bin/env bash
# Render every PlantUML diagram in design/ to PNG, and the class diagram to PDF.
# Usage: ./render.sh        (needs PlantUML: brew install plantuml)
# Output: design/diagrams/
set -euo pipefail
cd "$(dirname "$0")"

OUT=design/diagrams
mkdir -p "$OUT"
command -v plantuml >/dev/null || { echo "PlantUML not found. Install it with: brew install plantuml"; exit 1; }

# PlantUML finds the @startuml blocks in .puml files and inside 02_use_cases.md.
# -checkonly first, so a syntax error stops the script with the bad line number.
plantuml -checkonly design/*.puml design/02_use_cases.md
plantuml -tpng -o "$PWD/$OUT" design/*.puml design/02_use_cases.md

# Class diagram as a PDF for submission (PNG -> PDF with macOS sips).
if command -v sips >/dev/null; then
  sips -s format pdf "$OUT/04_class_diagram.png" --out "$OUT/04_class_diagram.pdf" >/dev/null
fi

ls -1 "$OUT"
