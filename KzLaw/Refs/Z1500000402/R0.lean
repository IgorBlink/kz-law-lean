import KzLaw.Acts.Z1500000402.S0

namespace KzLaw.Refs.Z1500000402.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000402.«a4-2», "3", some 2⟩, ⟨KzLaw.Acts.Z1500000402.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000402.«a11», "4", some 3⟩, ⟨KzLaw.Acts.Z1500000402.«a5», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000402.«a22», "", none⟩, ⟨KzLaw.Acts.Z1500000402.«a4», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000402.«a28», "", none⟩, ⟨KzLaw.Acts.Z1500000402.«a4», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000402.«a30-1», "", none⟩, ⟨KzLaw.Acts.Z1500000402.«a4», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000402.R0
