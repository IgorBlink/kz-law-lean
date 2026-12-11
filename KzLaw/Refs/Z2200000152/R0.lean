import KzLaw.Acts.Z2200000152.S0

namespace KzLaw.Refs.Z2200000152.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2200000152.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z2200000152.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000152.«a3», "2", some 1⟩, ⟨KzLaw.Acts.Z2200000152.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000152.«a3», "3", some 2⟩, ⟨KzLaw.Acts.Z2200000152.«a1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2200000152.«a3», "4", some 3⟩, ⟨KzLaw.Acts.Z2200000152.«a1», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2200000152.R0
