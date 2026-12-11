#!/usr/bin/env bash
# Run in a clean checkout. No network access. The two arguments are pinned source repositories.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.."
law=${1:?path to LawCodex/kz}
lex=${2:?path to lexifina/kazakhstan-law}
python3 tools/parse.py "$law/ru" build
python3 tools/refs.py build
python3 tools/gen_lean.py build .
python3 tools/fragments.py
python3 tools/schedules.py
python3 tools/catalog.py "$law" "$lex"
python3 tools/bilingual.py "$law"
python3 tools/instruments.py "$law"
lake build
bash tools/audit.sh
python3 tools/labour_results.py
python3 tools/coverage.py
python3 tools/review.py
python3 tools/site.py
python3 tools/test.py
