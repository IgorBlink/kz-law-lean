import KzLaw.Acts.Z2400000103.S0

namespace KzLaw.Refs.Z2400000103.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2400000103.«a38», "2", some 1⟩, ⟨KzLaw.Acts.Z2400000103.«a38», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a38», "3", some 2⟩, ⟨KzLaw.Acts.Z2400000103.«a38», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a38», "4", some 3⟩, ⟨KzLaw.Acts.Z2400000103.«a38», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "3", some 2⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "3", some 2⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "4", some 3⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "4", some 3⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "5", some 4⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "5", some 4⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a49», "5", some 4⟩, ⟨KzLaw.Acts.Z2400000103.«a49», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a53-1», "2", some 1⟩, ⟨KzLaw.Acts.Z2400000103.«a53-1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2400000103.«a54», "1", some 0⟩, ⟨KzLaw.Acts.Z2400000103.«a39», "2", some 4⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2400000103.R0
