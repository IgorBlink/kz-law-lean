import KzLaw.Acts.Z050000031_.S0

namespace KzLaw.Refs.Z050000031_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z050000031_.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z050000031_.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000031_.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z050000031_.«a7», "2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000031_.«a16», "4", some 3⟩, ⟨KzLaw.Acts.Z050000031_.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z050000031_.«a16», "4", some 3⟩, ⟨KzLaw.Acts.Z050000031_.«a7», "2", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z050000031_.R0
