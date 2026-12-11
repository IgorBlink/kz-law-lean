import KzLaw.Acts.Z1600000444.S0

namespace KzLaw.Refs.Z1600000444.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "2", some 6⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "3", some 13⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "4", some 14⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "4", some 14⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "2/3", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "4", some 14⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "2/4", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "4", some 14⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "2/5", some 11⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "4", some 14⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "2/6", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "6/1", some 32⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "6/2", some 33⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "6/3", some 34⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "6/4", some 35⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/5", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "8", some 37⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a6», "8", some 37⟩, ⟨KzLaw.Acts.Z1600000444.«a6», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a8», "3", some 5⟩, ⟨KzLaw.Acts.Z1600000444.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a9», "4", some 3⟩, ⟨KzLaw.Acts.Z1600000444.«a9», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a9», "8", some 7⟩, ⟨KzLaw.Acts.Z1600000444.«a9», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a10», "3", some 2⟩, ⟨KzLaw.Acts.Z1600000444.«a10», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a12», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000444.«a7», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a12», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000444.«a7», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000444.«a12», "2", some 1⟩, ⟨KzLaw.Acts.Z1600000444.«a12», "4", some 3⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000444.R0
