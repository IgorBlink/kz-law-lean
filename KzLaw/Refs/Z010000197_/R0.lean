import KzLaw.Acts.Z010000197_.S0

namespace KzLaw.Refs.Z010000197_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000197_.«a20», "3", some 2⟩, ⟨KzLaw.Acts.Z010000197_.«a19», "4", some 15⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000197_.«a20», "6", some 9⟩, ⟨KzLaw.Acts.Z010000197_.«a20», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000197_.«a31», "2", some 1⟩, ⟨KzLaw.Acts.Z010000197_.«a31», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000197_.«a36», "4", some 3⟩, ⟨KzLaw.Acts.Z010000197_.«a36», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000197_.«a39», "4", some 3⟩, ⟨KzLaw.Acts.Z010000197_.«a39», "3", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000197_.R0
