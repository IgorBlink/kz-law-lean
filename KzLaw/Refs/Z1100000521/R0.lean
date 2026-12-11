import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z1100000521.S0

namespace KzLaw.Refs.Z1100000521.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/1", some 0⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/2", some 1⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/3", some 2⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/4", some 3⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/5", some 4⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a1», "0/6", some 5⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1/6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "2", some 7⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "3", some 8⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "3", some 8⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "3/1", some 9⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "3/1", some 9⟩, ⟨KzLaw.Acts.K1400000226.«a71», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a2», "3/2", some 10⟩, ⟨KzLaw.Acts.K1400000226.«a72», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a3», "", none⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a5», "1", some 0⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a5», "5", some 4⟩, ⟨KzLaw.Acts.K1400000226.«a77», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1100000521.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a7», "2", some 1⟩, ⟨KzLaw.Acts.Z1100000521.«a4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000521.«a7», "4/5", some 8⟩, ⟨KzLaw.Acts.Z1100000521.«a2», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1100000521.R0
