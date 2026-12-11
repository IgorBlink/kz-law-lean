import KzLaw.Acts.Z020000330_.S0

namespace KzLaw.Refs.Z020000330_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000330_.«a14», "0/5", some 4⟩, ⟨KzLaw.Acts.Z020000330_.«a17», "2/5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000330_.«a18», "2", some 1⟩, ⟨KzLaw.Acts.Z020000330_.«a18», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000330_.«a19», "2", some 1⟩, ⟨KzLaw.Acts.Z020000330_.«a19», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000330_.R0
