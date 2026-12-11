import KzLaw.Acts.Z1300000094.S0

namespace KzLaw.Refs.Z1300000094.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a7», "5", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "4", some 3⟩, ⟨KzLaw.Acts.Z1300000094.«a7», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "5", some 4⟩, ⟨KzLaw.Acts.Z1300000094.«a7», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "5", some 4⟩, ⟨KzLaw.Acts.Z1300000094.«a7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a7», "6", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/2-1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/9", some 10⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/9-2", some 12⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "3", some 6⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "3", some 6⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/6", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "3", some 6⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/8", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a8-1», "3", some 6⟩, ⟨KzLaw.Acts.Z1300000094.«a9», "0/9-3", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a18», "0/1", some 0⟩, ⟨KzLaw.Acts.Z1300000094.«a12», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a19», "2", some 1⟩, ⟨KzLaw.Acts.Z1300000094.«a19», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a19-1», "3", some 2⟩, ⟨KzLaw.Acts.Z1300000094.«a19-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a22», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "4/3", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a22», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "4/4", some 7⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a22», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "4/5", some 8⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a22», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "4/6", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a24», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1300000094.«a8», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a27-3», "4/1", some 22⟩, ⟨KzLaw.Acts.Z1300000094.«a27-3», "8", some 48⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a27-3», "5", some 26⟩, ⟨KzLaw.Acts.Z1300000094.«a27-3», "8", some 48⟩⟩,
  ⟨⟨KzLaw.Acts.Z1300000094.«a27-3», "16", some 74⟩, ⟨KzLaw.Acts.Z1300000094.«a27-3», "3/7", some 20⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1300000094.R0
