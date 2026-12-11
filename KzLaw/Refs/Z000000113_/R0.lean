import KzLaw.Acts.Z000000113_.S0

namespace KzLaw.Refs.Z000000113_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z000000113_.«a18», "4", some 3⟩, ⟨KzLaw.Acts.Z000000113_.«a16», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z000000113_.R0
