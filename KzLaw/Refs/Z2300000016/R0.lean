import KzLaw.Acts.Z2300000016.S0

namespace KzLaw.Refs.Z2300000016.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000016.«a7», "5", some 4⟩, ⟨KzLaw.Acts.Z2300000016.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000016.«a9», "3", some 9⟩, ⟨KzLaw.Acts.Z2300000016.«a9», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000016.R0
