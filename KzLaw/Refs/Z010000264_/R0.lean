import KzLaw.Acts.Z010000264_.S0

namespace KzLaw.Refs.Z010000264_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z010000264_.«a6», "", none⟩, ⟨KzLaw.Acts.Z010000264_.«a1», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z010000264_.R0
