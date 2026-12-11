import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z2500000195.S0

namespace KzLaw.Refs.Z2500000195.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2500000195.«a2», "2", some 4⟩, ⟨KzLaw.Acts.Z2500000195.«a5», "4", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a2», "3", some 5⟩, ⟨KzLaw.Acts.Z2500000195.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a2», "4", some 6⟩, ⟨KzLaw.Acts.Z2500000195.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a2», "5", some 7⟩, ⟨KzLaw.Acts.Z2500000195.«a2», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z2500000195.«a2», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z2500000195.«a2», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a3», "4", some 7⟩, ⟨KzLaw.Acts.Z2500000195.«a3», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a3», "4", some 7⟩, ⟨KzLaw.Acts.Z2500000195.«a3», "3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a3», "6", some 11⟩, ⟨KzLaw.Acts.Z2500000195.«a5», "4", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a5», "2", some 1⟩, ⟨KzLaw.Acts.Z2500000195.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2500000195.«a5», "6", some 11⟩, ⟨KzLaw.Acts.K1400000226.«a79», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2500000195.R0
