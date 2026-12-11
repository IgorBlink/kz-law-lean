import KzLaw.Acts.Z1700000047.S0

namespace KzLaw.Refs.Z1700000047.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1700000047.«a14», "1-1", some 1⟩, ⟨KzLaw.Acts.Z1700000047.«a13», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1700000047.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z1700000047.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1700000047.«a16», "3", some 2⟩, ⟨KzLaw.Acts.Z1700000047.«a15», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1700000047.R0
