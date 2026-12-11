import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z1600000027.S0

namespace KzLaw.Refs.Z1600000027.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/1", some 0⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/2", some 1⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/3", some 2⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/4", some 3⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/4", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/5", some 4⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/5", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a1», "0/6", some 5⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2/6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a2», "3", some 8⟩, ⟨KzLaw.Acts.Z1600000027.«a2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a2», "3/2", some 10⟩, ⟨KzLaw.Acts.K1400000226.«a63», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a3», "", none⟩, ⟨KzLaw.Acts.Z1600000027.«a2», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a4», "2", some 8⟩, ⟨KzLaw.Acts.Z1600000027.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a7», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000027.«a4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a7», "5", some 4⟩, ⟨KzLaw.Acts.K1400000226.«a79», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000027.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000027.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000027.«a4», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000027.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "4/5", some 8⟩, ⟨KzLaw.Acts.Z1600000027.«a4», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a9», "4/5", some 8⟩, ⟨KzLaw.Acts.Z1600000027.«a4», "3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000027.«a10», "", none⟩, ⟨KzLaw.Acts.Z1600000027.«a9», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000027.R0
