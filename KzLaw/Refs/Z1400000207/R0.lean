import KzLaw.Acts.Z1400000207.S0

namespace KzLaw.Refs.Z1400000207.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1400000207.«a7-1», "5", some 4⟩, ⟨KzLaw.Acts.Z1400000207.«a7-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000207.«a10», "5", some 13⟩, ⟨KzLaw.Acts.Z1400000207.«a10», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1400000207.R0
