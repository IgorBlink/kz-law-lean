import KzLaw.Acts.Z2600000299.S0

namespace KzLaw.Refs.Z2600000299.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2600000299.«a10», "2", some 8⟩, ⟨KzLaw.Acts.Z2600000299.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000299.«a11», "2", some 19⟩, ⟨KzLaw.Acts.Z2600000299.«a11», "1/3", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2600000299.R0
