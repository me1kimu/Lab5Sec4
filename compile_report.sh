#!/bin/bash
# Script to compile the LaTeX report

set -e

echo "=== Compiling LaTeX Report ==="

# Compile twice to resolve references
pdflatex -interaction=nonstopmode lab05_informe.tex > /dev/null
pdflatex -interaction=nonstopmode lab05_informe.tex > /dev/null

# Clean up auxiliary files
rm -f lab05_informe.aux lab05_informe.log lab05_informe.out lab05_informe.toc

echo "=== Compilation Complete ==="
ls -lh lab05_informe.pdf
