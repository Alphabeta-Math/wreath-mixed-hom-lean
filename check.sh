#!/usr/bin/env bash
set -euo pipefail
mkdir -p .lake/build/lib/lean
lake env lean -o .lake/build/lib/lean/StandaloneWreathMixedHom.olean StandaloneWreathMixedHom.lean
lake env lean Check.lean
