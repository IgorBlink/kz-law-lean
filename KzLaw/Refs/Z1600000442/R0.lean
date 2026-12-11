import KzLaw.Acts.K1500000375.S0
import KzLaw.Acts.Z1600000442.S0

namespace KzLaw.Refs.Z1600000442.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000442.«a5», "0/8-1", some 8⟩, ⟨KzLaw.Acts.Z1600000442.«a26-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a5», "0/8-2", some 9⟩, ⟨KzLaw.Acts.Z1600000442.«a26-2», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a6», "", none⟩, ⟨KzLaw.Acts.K1500000375.«a143», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-2», "4", some 7⟩, ⟨KzLaw.Acts.K1500000375.«a143», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-2», "5", some 8⟩, ⟨KzLaw.Acts.K1500000375.«a153», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-2», "10", some 13⟩, ⟨KzLaw.Acts.K1500000375.«a144», "5/2-1", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-2», "12", some 15⟩, ⟨KzLaw.Acts.Z1600000442.«a7-2», "10", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-3», "1", some 0⟩, ⟨KzLaw.Acts.K1500000375.«a144-4», "3/1", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a7-3», "1", some 0⟩, ⟨KzLaw.Acts.K1500000375.«a144-4», "3/5", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a9», "2", some 12⟩, ⟨KzLaw.Acts.Z1600000442.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a26-3», "1", some 0⟩, ⟨KzLaw.Acts.Z1600000442.«a26-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a26-3», "3", some 2⟩, ⟨KzLaw.Acts.Z1600000442.«a26-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000442.«a26-3», "4", some 3⟩, ⟨KzLaw.Acts.Z1600000442.«a7», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000442.R0
