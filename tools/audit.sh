#!/bin/bash
# What the proofs rest on. Fails if any Lean file uses sorry or native_decide, or declares an axiom; then prints, for one
# theorem of each layer (layer 1: structure and references; layer 2: the Labour Code's rules), the axioms it depends on (expected: none, or only propext / Classical.choice / Quot.sound).
# Adapted from lexifina/lean-us-law tools/audit.sh (CC0).
set -e
cd "$(dirname "$0")/.."
export PATH=$HOME/.elan/bin:$PATH
if grep -rnE '\bsorry\b|native_decide|^\s*axiom\s|implemented_by|@\[extern' --include=*.lean KzLaw KzLaw.lean Logic Logic.lean; then
  echo "FAIL: forbidden construct found"; exit 1
fi
echo "no sorry, native_decide, axiom, implemented_by or extern in $(find KzLaw Logic -name '*.lean' | wc -l | tr -d ' ') files"
out=$(mktemp -t kzaudit).lean
f=$(ls KzLaw/Refs/*/R0.lean | head -1); ns=$(grep -m1 '^namespace ' "$f" | cut -d' ' -f2); m=$(echo "${f%.lean}" | tr / .)
{ echo "import KzLaw.Acts.K1500000414"; echo "import $m"; echo "import KzLaw.Faults.F0"; echo "import KzLaw.Labour"
  echo "#print axioms KzLaw.Acts.K1500000414.own"; echo "#print axioms $ns.r0_ok"; echo "#print axioms KzLaw.Faults.F0.all_ok"
  echo "#print axioms KzLaw.Ref.all_sound"
  for t in KzLaw.Labour.covered KzLaw.Labour.Ch06.Weekly.sound KzLaw.Labour.Ch06.MinorHours.gap \
      KzLaw.Labour.Ch04a.Transfer.inconsistent KzLaw.Labour.Ch04b.Extend.resolved KzLaw.Labour.Cross.RotationPregnant.inconsistent \
      KzLaw.Labour.Cross.SeasonSick.always_sick KzLaw.Labour.Question.sound_of_check Logic.GLaw.consistent_iff; do
    echo "#print axioms $t"; done; } > "$out"
sed 's/^/  /' "$out"
lake env lean "$out"
