import KzLaw.Acts.K1400000226.S0
import KzLaw.Acts.Z090000191_.S0
import KzLaw.Acts.Z1600000498.S0

namespace KzLaw.Refs.Z1600000498.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1600000498.«a22», "7", some 6⟩, ⟨KzLaw.Acts.K1400000226.«a216», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000498.«a22», "7", some 6⟩, ⟨KzLaw.Acts.K1400000226.«a217», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000498.«a23», "1/1-1", some 2⟩, ⟨KzLaw.Acts.Z1600000498.«a23-1», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000498.«a23», "2/1", some 10⟩, ⟨KzLaw.Acts.Z1600000498.«a9», "3", some 13⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000498.«a23», "2", some 9⟩, ⟨KzLaw.Acts.Z090000191_.«a12», "8", some 32⟩⟩,
  ⟨⟨KzLaw.Acts.Z1600000498.«a42», "4", some 9⟩, ⟨KzLaw.Acts.Z1600000498.«a42», "1", some 0⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1600000498.R0
