import KzLaw.Acts.Z1500000320.S0

namespace KzLaw.Refs.Z1500000320.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000320.«a10», "1/4", some 4⟩, ⟨KzLaw.Acts.Z1500000320.«a17», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000320.«a14», "3", some 2⟩, ⟨KzLaw.Acts.Z1500000320.«a23», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000320.R0
