import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z1100000401.S0

namespace KzLaw.Refs.Z1100000401.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1100000401.«a1», "1", some 0⟩, ⟨KzLaw.Acts.K1400000226.«a68», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a1», "2", some 1⟩, ⟨KzLaw.Acts.Z1100000401.«a1», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a7», "3", some 2⟩, ⟨KzLaw.Acts.Z1100000401.«a7», "1", some 0⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a14», "4", some 10⟩, ⟨KzLaw.Acts.Z1100000401.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a14», "4", some 10⟩, ⟨KzLaw.Acts.Z1100000401.«a14», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a15», "2", some 1⟩, ⟨KzLaw.Acts.Z1100000401.«a16», "3", some 2⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a16», "4", some 9⟩, ⟨KzLaw.Acts.Z1100000401.«a9», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a22», "6", some 7⟩, ⟨KzLaw.Acts.Z1100000401.«a21», "2/5", some 6⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a23», "4/2", some 5⟩, ⟨KzLaw.Acts.Z1100000401.«a26», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a24», "6/2", some 7⟩, ⟨KzLaw.Acts.Z1100000401.«a26», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a26», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1100000401.«a23», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a26», "1/5", some 5⟩, ⟨KzLaw.Acts.Z1100000401.«a24», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a26», "2", some 6⟩, ⟨KzLaw.Acts.Z1100000401.«a26», "1/3", some 3⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a26», "2", some 6⟩, ⟨KzLaw.Acts.Z1100000401.«a26», "1/4", some 4⟩⟩,
  ⟨⟨KzLaw.Acts.Z1100000401.«a26», "2", some 6⟩, ⟨KzLaw.Acts.Z1100000401.«a26», "1/5", some 5⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1100000401.R0
