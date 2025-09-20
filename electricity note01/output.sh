#!/bin/bash
# render.sh - Compile LaTeX file with xelatex

# Name of your LaTeX file (without extension)
TEXFILE="note1-en"

# Run xelatex twice to ensure references and TOC are updated
xelatex -interaction=nonstopmode "${TEXFILE}.tex"
xelatex -interaction=nonstopmode "${TEXFILE}.tex"

# Optional: open PDF automatically (Linux)
if command -v xdg-open &> /dev/null
then
    xdg-open "${TEXFILE}.pdf"
fi
