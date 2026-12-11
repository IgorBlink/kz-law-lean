import KzLaw.Acts.Z920002600_.S0

namespace KzLaw.Refs.Z920002600_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z920002600_.«a15», "", none⟩, ⟨KzLaw.Acts.Z920002600_.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920002600_.«a16», "", none⟩, ⟨KzLaw.Acts.Z920002600_.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z920002600_.«a17», "1", some 0⟩, ⟨KzLaw.Acts.Z920002600_.«a6», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z920002600_.R0
