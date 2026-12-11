import KzLaw.Acts.Z010000173_.S0

namespace KzLaw.Refs.Z010000173_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000173_.«a5», "", none⟩, ⟨KzLaw.Acts.Z010000173_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000173_.«a6», "", none⟩, ⟨KzLaw.Acts.Z010000173_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000173_.«a7», "", none⟩, ⟨KzLaw.Acts.Z010000173_.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z010000173_.«a8», "", none⟩, ⟨KzLaw.Acts.Z010000173_.«a1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000173_.R0
