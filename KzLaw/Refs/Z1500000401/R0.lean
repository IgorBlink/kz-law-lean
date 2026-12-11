import KzLaw.Acts.Z1500000401.S0

namespace KzLaw.Refs.Z1500000401.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1500000401.«a1», "0/7-1", some 10⟩, ⟨KzLaw.Acts.Z1500000401.«a6», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a4-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1500000401.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a5», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a5», "3", some 2⟩, ⟨KzLaw.Acts.Z1500000401.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a5», "4", some 3⟩, ⟨KzLaw.Acts.Z1500000401.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a9», "2-1", some 19⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a9», "2-1/2", some 21⟩, ⟨KzLaw.Acts.Z1500000401.«a5», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a9», "3", some 23⟩, ⟨KzLaw.Acts.Z1500000401.«a9», "2", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a12», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a12», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a16», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a16», "3", some 2⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a16», "4", some 20⟩, ⟨KzLaw.Acts.Z1500000401.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a16», "5", some 21⟩, ⟨KzLaw.Acts.Z1500000401.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a16», "6", some 24⟩, ⟨KzLaw.Acts.Z1500000401.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/7", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "3", some 2⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "5", some 4⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "6", some 5⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a17», "6", some 5⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a19-1», "2", some 1⟩, ⟨KzLaw.Acts.Z1500000401.«a8», "0/1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a19-1», "14", some 33⟩, ⟨KzLaw.Acts.Z1500000401.«a19-1», "13", some 27⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a19-1», "15", some 34⟩, ⟨KzLaw.Acts.Z1500000401.«a19-1», "20", some 62⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a19-1», "20/9", some 73⟩, ⟨KzLaw.Acts.Z1500000401.«a19-1», "15", some 34⟩⟩,
  ⟨⟨KzLaw.Acts.Z1500000401.«a19-1», "20/9", some 73⟩, ⟨KzLaw.Acts.Z1500000401.«a19-1», "16", some 41⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1500000401.R0
