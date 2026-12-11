import KzLaw.Acts.K1400000231.S0
import KzLaw.Acts.K2300000224.S0
import KzLaw.Acts.Z020000345_.S0

namespace KzLaw.Refs.Z020000345_.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z020000345_.«a7-3», "1", some 0⟩, ⟨KzLaw.Acts.Z020000345_.«a7-7», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a7-5», "", none⟩, ⟨KzLaw.Acts.Z020000345_.«a7-3», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a7-7», "2", some 1⟩, ⟨KzLaw.Acts.Z020000345_.«a7-7», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a7-7», "2", some 1⟩, ⟨KzLaw.Acts.Z020000345_.«a7-7», "4", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a14», "4", some 3⟩, ⟨KzLaw.Acts.Z020000345_.«a14», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a28-2», "3/13", some 15⟩, ⟨KzLaw.Acts.K1400000231.«a35», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a28-2», "3/13", some 15⟩, ⟨KzLaw.Acts.K1400000231.«a35», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a30», "1", some 0⟩, ⟨KzLaw.Acts.K2300000224.«a133», "1/1", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a30», "1", some 0⟩, ⟨KzLaw.Acts.K2300000224.«a133», "1/2", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a30», "1", some 0⟩, ⟨KzLaw.Acts.K2300000224.«a133», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a30», "1", some 0⟩, ⟨KzLaw.Acts.K2300000224.«a133», "1/9", some 9⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a39», "2", some 1⟩, ⟨KzLaw.Acts.Z020000345_.«a39», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-1», "4", some 6⟩, ⟨KzLaw.Acts.Z020000345_.«a52-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-1», "5", some 7⟩, ⟨KzLaw.Acts.Z020000345_.«a52-1», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-3», "2/10", some 11⟩, ⟨KzLaw.Acts.Z020000345_.«a52-3», "15", some 44⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-3», "2/10", some 11⟩, ⟨KzLaw.Acts.Z020000345_.«a52-3», "16", some 49⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-3», "11", some 35⟩, ⟨KzLaw.Acts.Z020000345_.«a52-2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z020000345_.«a52-3», "14/1", some 39⟩, ⟨KzLaw.Acts.Z020000345_.«a52-2», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z020000345_.R0
