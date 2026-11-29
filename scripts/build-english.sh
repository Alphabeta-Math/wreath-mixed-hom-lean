#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
pdflatex -interaction=nonstopmode -halt-on-error -output-directory english english/mixed-hom-vector-spaces.tex
pdflatex -interaction=nonstopmode -halt-on-error -output-directory english english/mixed-hom-vector-spaces.tex
