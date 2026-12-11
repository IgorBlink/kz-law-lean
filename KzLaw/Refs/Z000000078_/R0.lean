import KzLaw.Acts.Z000000078_.S0

namespace KzLaw.Refs.Z000000078_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000078_.«a3», "2/1-1", some 5⟩, ⟨KzLaw.Acts.Z000000078_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a3», "2/3-1", some 8⟩, ⟨KzLaw.Acts.Z000000078_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a14», "4", some 3⟩, ⟨KzLaw.Acts.Z000000078_.«a11», "2/2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a14», "4", some 3⟩, ⟨KzLaw.Acts.Z000000078_.«a11», "2/2-1", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a16», "1", some 0⟩, ⟨KzLaw.Acts.Z000000078_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a23», "3", some 2⟩, ⟨KzLaw.Acts.Z000000078_.«a23», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-1», "3", some 4⟩, ⟨KzLaw.Acts.Z000000078_.«a24-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-3», "6", some 12⟩, ⟨KzLaw.Acts.Z000000078_.«a20», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-4», "1", some 0⟩, ⟨KzLaw.Acts.Z000000078_.«a24-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-4», "2", some 1⟩, ⟨KzLaw.Acts.Z000000078_.«a24-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-4», "3", some 2⟩, ⟨KzLaw.Acts.Z000000078_.«a24-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z000000078_.«a24-6», "", none⟩, ⟨KzLaw.Acts.Z000000078_.«a4», "5", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000078_.R0
