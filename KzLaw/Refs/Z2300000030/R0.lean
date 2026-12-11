import KzLaw.Acts.Z2300000030.S0

namespace KzLaw.Refs.Z2300000030.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000030.«a8», "1/4", some 4⟩, ⟨KzLaw.Acts.Z2300000030.«a12», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000030.«a12», "4", some 3⟩, ⟨KzLaw.Acts.Z2300000030.«a6», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000030.R0
