import KzLaw.Acts.Z990000422_.S0

namespace KzLaw.Refs.Z990000422_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z990000422_.«a4», "2", some 1⟩, ⟨KzLaw.Acts.Z990000422_.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a6», "2", some 1⟩, ⟨KzLaw.Acts.Z990000422_.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a6», "3", some 2⟩, ⟨KzLaw.Acts.Z990000422_.«a6», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a6», "3", some 2⟩, ⟨KzLaw.Acts.Z990000422_.«a6», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z990000422_.«a5», "3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z990000422_.«a14», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a14», "3", some 9⟩, ⟨KzLaw.Acts.Z990000422_.«a14», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a17», "0/3", some 2⟩, ⟨KzLaw.Acts.Z990000422_.«a14», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a17», "0/3", some 2⟩, ⟨KzLaw.Acts.Z990000422_.«a14», "2", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a20-2», "4", some 7⟩, ⟨KzLaw.Acts.Z990000422_.«a20-2», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a22», "1/1", some 1⟩, ⟨KzLaw.Acts.Z990000422_.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a22-1», "5/1", some 10⟩, ⟨KzLaw.Acts.Z990000422_.«a22-1», "4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z990000422_.«a23», "2", some 11⟩, ⟨KzLaw.Acts.Z990000422_.«a22-1», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z990000422_.R0
