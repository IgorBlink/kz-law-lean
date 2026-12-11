import KzLaw.Acts.Z2600000298.S0

namespace KzLaw.Refs.Z2600000298.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2600000298.«a9», "4", some 11⟩, ⟨KzLaw.Acts.Z2600000298.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000298.«a14», "4/4", some 11⟩, ⟨KzLaw.Acts.Z2600000298.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000298.«a15», "1/9", some 9⟩, ⟨KzLaw.Acts.Z2600000298.«a21», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2600000298.«a15», "2", some 12⟩, ⟨KzLaw.Acts.Z2600000298.«a15», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2600000298.R0
