import KzLaw.Acts.K1400000231.S0
import KzLaw.Acts.Z1600000042.S0

namespace KzLaw.Refs.Z1600000042.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000042.«a6-1», "3", some 2⟩, ⟨KzLaw.Acts.Z1600000042.«a4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000042.«a12», "2-1/2", some 4⟩, ⟨KzLaw.Acts.K1400000231.«a35», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000042.«a14», "4", some 7⟩, ⟨KzLaw.Acts.Z1600000042.«a13», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000042.R0
