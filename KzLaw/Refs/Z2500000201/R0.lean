import KzLaw.Acts.Z2500000201.S0

namespace KzLaw.Refs.Z2500000201.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2500000201.«a13», "2", some 9⟩, ⟨KzLaw.Acts.Z2500000201.«a13», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000201.«a23», "8", some 49⟩, ⟨KzLaw.Acts.Z2500000201.«a23», "5", some 31⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000201.«a23», "15", some 81⟩, ⟨KzLaw.Acts.Z2500000201.«a23», "3/1", some 13⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2500000201.R0
