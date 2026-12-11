import KzLaw.Acts.Z940007000_.S0

namespace KzLaw.Refs.Z940007000_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z940007000_.«a6-2», "4", some 3⟩, ⟨KzLaw.Acts.Z940007000_.«a6-2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a6-2», "4", some 3⟩, ⟨KzLaw.Acts.Z940007000_.«a6-2», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a23-1», "3", some 2⟩, ⟨KzLaw.Acts.Z940007000_.«a23-1», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a24-2», "2", some 1⟩, ⟨KzLaw.Acts.Z940007000_.«a24-2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z940007000_.«a24-2», "3", some 2⟩, ⟨KzLaw.Acts.Z940007000_.«a24-2», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z940007000_.R0
