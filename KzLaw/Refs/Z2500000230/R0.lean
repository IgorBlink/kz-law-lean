import KzLaw.Acts.Z2500000230.S0

namespace KzLaw.Refs.Z2500000230.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2500000230.«a18», "2", some 5⟩, ⟨KzLaw.Acts.Z2500000230.«a17», "3", some 8⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2500000230.R0
