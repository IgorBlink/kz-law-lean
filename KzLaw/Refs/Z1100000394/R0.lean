import KzLaw.Acts.Z1100000394.S0

namespace KzLaw.Refs.Z1100000394.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1100000394.«a5», "2-2", some 12⟩, ⟨KzLaw.Acts.Z1100000394.«a5», "1/2", some 2⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1100000394.R0
