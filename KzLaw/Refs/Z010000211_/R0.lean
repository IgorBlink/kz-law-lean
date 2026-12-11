import KzLaw.Acts.Z010000211_.S0

namespace KzLaw.Refs.Z010000211_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000211_.«a7-1», "2", some 1⟩, ⟨KzLaw.Acts.Z010000211_.«a7-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000211_.«a27-2», "4", some 7⟩, ⟨KzLaw.Acts.Z010000211_.«a27-3», "1/2", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000211_.R0
