import KzLaw.Acts.Z2300000181.S0

namespace KzLaw.Refs.Z2300000181.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000181.«a8», "2", some 11⟩, ⟨KzLaw.Acts.Z2300000181.«a8», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000181.«a8», "3", some 15⟩, ⟨KzLaw.Acts.Z2300000181.«a8», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000181.R0
