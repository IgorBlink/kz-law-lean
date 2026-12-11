import KzLaw.Acts.Z030000370_.S0

namespace KzLaw.Refs.Z030000370_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z030000370_.«a5-4», "4/1", some 21⟩, ⟨KzLaw.Acts.Z030000370_.«a5-4», "8", some 46⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a5-4», "5", some 25⟩, ⟨KzLaw.Acts.Z030000370_.«a5-4», "8", some 46⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a5-4», "16", some 72⟩, ⟨KzLaw.Acts.Z030000370_.«a5-4», "3/6", some 19⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a7», "7", some 7⟩, ⟨KzLaw.Acts.Z030000370_.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a7», "7", some 7⟩, ⟨KzLaw.Acts.Z030000370_.«a7», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a7», "7", some 7⟩, ⟨KzLaw.Acts.Z030000370_.«a7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a16», "3", some 2⟩, ⟨KzLaw.Acts.Z030000370_.«a16», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a21», "3", some 8⟩, ⟨KzLaw.Acts.Z030000370_.«a21», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z030000370_.«a22», "4", some 3⟩, ⟨KzLaw.Acts.Z030000370_.«a22», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z030000370_.R0
