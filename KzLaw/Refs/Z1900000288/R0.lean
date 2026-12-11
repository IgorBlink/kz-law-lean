import KzLaw.Acts.K940001000_.S0
import KzLaw.Acts.Z1900000288.S0

namespace KzLaw.Refs.Z1900000288.R0
open KzLaw

noncomputable def r0 : List Ref := [
  ⟨⟨KzLaw.Acts.Z1900000288.«a4», "3", some 2⟩, ⟨KzLaw.Acts.Z1900000288.«a4», "2", some 1⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a18», "", none⟩, ⟨KzLaw.Acts.K940001000_.«a256», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a34», "2", some 1⟩, ⟨KzLaw.Acts.Z1900000288.«a30», "", none⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a34-2», "4/5", some 16⟩, ⟨KzLaw.Acts.Z1900000288.«a34-2», "3", some 5⟩⟩,
  ⟨⟨KzLaw.Acts.Z1900000288.«a35», "1", some 0⟩, ⟨KzLaw.Acts.K940001000_.«a247», "", none⟩⟩]
theorem r0_ok : r0.all Ref.ok = true := by decide +kernel

end KzLaw.Refs.Z1900000288.R0
