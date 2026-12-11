import KzLaw.Acts.Z070000305_.S0

namespace KzLaw.Refs.Z070000305_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z070000305_.«a4», "2", some 8⟩, ⟨KzLaw.Acts.Z070000305_.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "2", some 3⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "4", some 12⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "5", some 20⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "6", some 26⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "7", some 31⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a7», "8", some 34⟩, ⟨KzLaw.Acts.Z070000305_.«a7», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z070000305_.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z070000305_.«a15», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z070000305_.R0
