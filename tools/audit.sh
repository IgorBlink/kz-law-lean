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
dir=$(mktemp -d)
trap 'rm -f "$dir/Audit.lean" "$dir/axioms.txt"; rmdir "$dir"' EXIT
out="$dir/Audit.lean"
f=$(ls KzLaw/Refs/*/R0.lean | head -1); ns=$(grep -m1 '^namespace ' "$f" | cut -d' ' -f2); m=$(echo "${f%.lean}" | tr / .)
{ echo "import KzLaw.Acts.K1500000414"; echo "import $m"; echo "import KzLaw.Faults.F0"; echo "import KzLaw.Checks"; echo "import KzLaw.Tables"; echo "import KzLaw.Insurance"; echo "import KzLaw.Fragments.F0"
  echo "#print axioms KzLaw.Acts.K1500000414.own"; echo "#print axioms $ns.r0_ok"; echo "#print axioms KzLaw.Faults.F0.all_ok"
  echo "#print axioms KzLaw.Ref.all_sound"
  for t in KzLaw.Bilingual.rates KzLaw.Bilingual.premiums KzLaw.Insurance.bounded KzLaw.Insurance.tenOverlaps \
      KzLaw.Tables.landAudit KzLaw.Tables.progressive KzLaw.Tables.twoObjects KzLaw.Tables.conserved KzLaw.Tables.suspension_iff \
      KzLaw.Checks.tax510 KzLaw.Checks.taxStep KzLaw.Checks.budgetCompatible KzLaw.Fragment.source \
      KzLaw.Fragments.F0.sourced KzLaw.Labour.Supplement.Balance.sound KzLaw.Labour.Ch07.Maternity.gap \
      KzLaw.Labour.covered KzLaw.Labour.Ch06.Weekly.sound KzLaw.Labour.Ch06.MinorHours.gap \
      KzLaw.Labour.Ch04a.Transfer.literal_inconsistent KzLaw.Labour.Ch04b.Extend.resolved KzLaw.Labour.Cross.RotationPregnant.inconsistent \
      KzLaw.Labour.Cross.SeasonSick.always_sick KzLaw.Labour.Question.sound_of_check Logic.GLaw.consistent_iff; do
    echo "#print axioms $t"; done; } > "$out"
sed 's/^/  /' "$out"
lake env lean "$out" > "$dir/axioms.txt" || { cat "$dir/axioms.txt"; exit 1; }
cat "$dir/axioms.txt"
python3 - "$dir/axioms.txt" <<'PYTHON'
import re,sys
s=open(sys.argv[1]).read()
assert s.count('axioms') == 29
for names in re.findall(r'depends on axioms: \[(.*?)\]',s,re.S):
    assert set(re.split(r',\s*',names)) <= {'propext','Classical.choice','Quot.sound'}, names
PYTHON
