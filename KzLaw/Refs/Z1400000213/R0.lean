import KzLaw.Acts.Z1400000213.S0

namespace KzLaw.Refs.Z1400000213.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "2", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1/6", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "2", some 7⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a3», "2/2", some 9⟩, ⟨KzLaw.Acts.Z1400000213.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a5», "1/1", some 1⟩, ⟨KzLaw.Acts.Z1400000213.«a5», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a5», "3", some 5⟩, ⟨KzLaw.Acts.Z1400000213.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a5», "3", some 5⟩, ⟨KzLaw.Acts.Z1400000213.«a5», "4", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a5», "8", some 10⟩, ⟨KzLaw.Acts.Z1400000213.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a6», "1/1", some 1⟩, ⟨KzLaw.Acts.Z1400000213.«a8», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a6», "2/1", some 4⟩, ⟨KzLaw.Acts.Z1400000213.«a8», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1400000213.«a10», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "2", some 5⟩, ⟨KzLaw.Acts.Z1400000213.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "3", some 6⟩, ⟨KzLaw.Acts.Z1400000213.«a7», "4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "7", some 13⟩, ⟨KzLaw.Acts.Z1400000213.«a7», "5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "8", some 17⟩, ⟨KzLaw.Acts.Z1400000213.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "8", some 17⟩, ⟨KzLaw.Acts.Z1400000213.«a3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a7», "8", some 17⟩, ⟨KzLaw.Acts.Z1400000213.«a7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a8», "4", some 5⟩, ⟨KzLaw.Acts.Z1400000213.«a8», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a9», "4", some 10⟩, ⟨KzLaw.Acts.Z1400000213.«a9», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a10», "2", some 1⟩, ⟨KzLaw.Acts.Z1400000213.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a10», "5", some 8⟩, ⟨KzLaw.Acts.Z1400000213.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1400000213.«a10», "6", some 9⟩, ⟨KzLaw.Acts.Z1400000213.«a10», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1400000213.R0
