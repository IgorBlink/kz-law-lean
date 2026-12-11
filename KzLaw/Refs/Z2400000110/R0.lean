import KzLaw.Acts.Z2400000110.S0

namespace KzLaw.Refs.Z2400000110.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2400000110.«a8», "2", some 7⟩, ⟨KzLaw.Acts.Z2400000110.«a8», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2400000110.R0
