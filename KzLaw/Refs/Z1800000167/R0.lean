import KzLaw.Acts.K2500000214.S2
import KzLaw.Acts.Z1800000167.S0

namespace KzLaw.Refs.Z1800000167.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1800000167.«a1», "3", some 25⟩, ⟨KzLaw.Acts.Z1800000167.«a1», "4", some 26⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a1», "4", some 26⟩, ⟨KzLaw.Acts.Z1800000167.«a1», "3", some 25⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a3», "2", some 1⟩, ⟨KzLaw.Acts.Z1800000167.«a2», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a7», "1/2", some 2⟩, ⟨KzLaw.Acts.Z1800000167.«a7», "4", some 18⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a8», "1", some 0⟩, ⟨KzLaw.Acts.Z1800000167.«a16», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a13», "1/5", some 5⟩, ⟨KzLaw.Acts.K2500000214.«a679», "1/39", some 39⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a19», "6/7", some 16⟩, ⟨KzLaw.Acts.Z1800000167.«a15», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a20-1», "1", some 0⟩, ⟨KzLaw.Acts.Z1800000167.«a9», "2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a20-1», "2", some 1⟩, ⟨KzLaw.Acts.Z1800000167.«a20», "3/3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a20-1», "6", some 12⟩, ⟨KzLaw.Acts.Z1800000167.«a20», "3/3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a22», "2/3", some 4⟩, ⟨KzLaw.Acts.Z1800000167.«a22», "2/1", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a22», "2/3", some 4⟩, ⟨KzLaw.Acts.Z1800000167.«a22», "2/2", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a22», "3", some 5⟩, ⟨KzLaw.Acts.Z1800000167.«a22», "2/3", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a24», "2", some 1⟩, ⟨KzLaw.Acts.Z1800000167.«a24», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1800000167.«a24», "3", some 2⟩, ⟨KzLaw.Acts.Z1800000167.«a24», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1800000167.R0
