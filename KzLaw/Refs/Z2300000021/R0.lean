import KzLaw.Acts.K1400000231.S1
import KzLaw.Acts.K1500000377.S0
import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.Z2300000021.S0

namespace KzLaw.Refs.Z2300000021.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z2300000021.«a1», "0/1", some 0⟩, ⟨KzLaw.Acts.Z2300000021.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a1», "0/2", some 1⟩, ⟨KzLaw.Acts.Z2300000021.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a2», "4", some 3⟩, ⟨KzLaw.Acts.Z2300000021.«a2», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a5», "2", some 1⟩, ⟨KzLaw.Acts.Z2300000021.«a5», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a14», "5", some 13⟩, ⟨KzLaw.Acts.Z2300000021.«a15», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a16», "5", some 4⟩, ⟨KzLaw.Acts.Z2300000021.«a15», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a17», "5", some 11⟩, ⟨KzLaw.Acts.Z2300000021.«a17», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a17», "11", some 19⟩, ⟨KzLaw.Acts.K1500000377.«a158», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a19», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000021.«a19», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a19», "4", some 9⟩, ⟨KzLaw.Acts.Z2300000021.«a14», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a20», "3", some 2⟩, ⟨KzLaw.Acts.Z2300000021.«a25», "9", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a21», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000021.«a20», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a25», "1-1", some 5⟩, ⟨KzLaw.Acts.Z2300000021.«a25», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a25», "1-1", some 5⟩, ⟨KzLaw.Acts.Z2300000021.«a25», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a27», "2/2", some 3⟩, ⟨KzLaw.Acts.Z2300000021.«a27», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a27», "2", some 1⟩, ⟨KzLaw.Acts.Z2300000021.«a26», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a28», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000021.«a28», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a28», "1", some 0⟩, ⟨KzLaw.Acts.Z2300000021.«a28», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a29», "1", some 0⟩, ⟨KzLaw.Acts.K1500000377.«a223», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a33», "9", some 21⟩, ⟨KzLaw.Acts.K940001000_.«a9», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z2300000021.«a35», "8", some 14⟩, ⟨KzLaw.Acts.K1400000231.«a559», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z2300000021.R0
