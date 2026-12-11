import KzLaw.Acts.Z1400000211.S0

namespace KzLaw.Refs.Z1400000211.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1400000211.«a10», "3", some 2⟩, ⟨KzLaw.Acts.Z1400000211.«a10», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000211.«a26», "3", some 2⟩, ⟨KzLaw.Acts.Z1400000211.«a26», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000211.«a26», "3", some 2⟩, ⟨KzLaw.Acts.Z1400000211.«a26», "2", some 1⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1400000211.R0
