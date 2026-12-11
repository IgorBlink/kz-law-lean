import KzLaw.Acts.Z1000000351.S0

namespace KzLaw.Refs.Z1000000351.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1000000351.«a22», "1", some 0⟩, ⟨KzLaw.Acts.Z1000000351.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1000000351.«a22», "1", some 0⟩, ⟨KzLaw.Acts.Z1000000351.«a21», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1000000351.R0
