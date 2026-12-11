import KzLaw.Acts.Z2400000089.S0

namespace KzLaw.Refs.Z2400000089.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2400000089.«a10», "2/2", some 3⟩, ⟨KzLaw.Acts.Z2400000089.«a11», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000089.«a13», "1", some 0⟩, ⟨KzLaw.Acts.Z2400000089.«a12», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2400000089.R0
