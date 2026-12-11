import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z960000028_.S0

namespace KzLaw.Refs.Z960000028_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z960000028_.«a3», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a4», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a5», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a6», "", none⟩, ⟨KzLaw.Acts.K1400000226.«a79», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a8», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a15», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a14», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z960000028_.«a16», "", none⟩, ⟨KzLaw.Acts.Z960000028_.«a7», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z960000028_.R0
